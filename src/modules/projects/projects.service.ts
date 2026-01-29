import {
  Injectable,
  NotFoundException,
  ConflictException,
} from '@nestjs/common';
import { CreateProjectDto } from './dto/create-project.dto';
import { UpdateProjectDto } from './dto/update-project.dto';
import { FilterProjectDto } from './dto/filter-project.dto';
import { PrismaService } from '../../database/prisma/prisma.service';
import {
  PaginationDto,
  PaginatedResponse,
} from '../../common/dto/pagination.dto';
import { Prisma } from '@prisma/client';

@Injectable()
export class ProjectsService {
  constructor(private prisma: PrismaService) {}

  async create(createProjectDto: CreateProjectDto) {
    const existingProject = await this.prisma.project.findUnique({
      where: { code: createProjectDto.code },
    });

    if (existingProject) {
      throw new ConflictException('El código del proyecto ya existe');
    }

    const owner = await this.prisma.user.findUnique({
      where: { id: createProjectDto.ownerId },
    });

    if (!owner) {
      throw new NotFoundException(
        `Usuario con ID ${createProjectDto.ownerId} no encontrado`,
      );
    }

    if (createProjectDto.companyId) {
      const company = await this.prisma.company.findUnique({
        where: { id: createProjectDto.companyId },
      });

      if (!company) {
        throw new NotFoundException(
          `Empresa con ID ${createProjectDto.companyId} no encontrada`,
        );
      }
    }

    const project = await this.prisma.project.create({
      data: {
        ...createProjectDto,
        startDate: createProjectDto.startDate
          ? new Date(createProjectDto.startDate)
          : null,
        endDate: createProjectDto.endDate
          ? new Date(createProjectDto.endDate)
          : null,
      },
      include: {
        owner: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
          },
        },
        company: {
          select: {
            id: true,
            name: true,
          },
        },
      },
    });

    if (createProjectDto.isShared && createProjectDto.companyId) {
      const companyUsers = await this.prisma.user.findMany({
        where: {
          companyId: createProjectDto.companyId,
        },
        select: {
          id: true,
        },
      });

      const membersToCreate = companyUsers
        .filter((user) => user.id !== createProjectDto.ownerId)
        .map((user) => ({
          projectId: project.id,
          userId: user.id,
        }));

      if (membersToCreate.length > 0) {
        await this.prisma.projectMember.createMany({
          data: membersToCreate,
        });
      }
    }

    return project;
  }

  async findAll(paginationDto: PaginationDto): Promise<PaginatedResponse<any>> {
    const { page = 1, limit = 10, skip } = paginationDto;

    const [data, total] = await Promise.all([
      this.prisma.project.findMany({
        skip,
        take: limit,
        select: {
          code: true,
          name: true,
          status: true,
        },
        orderBy: {
          createdAt: 'desc',
        },
      }),
      this.prisma.project.count(),
    ]);

    return {
      data,
      meta: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  async searchProjects(filterDto: FilterProjectDto): Promise<PaginatedResponse<any>> {
    const { page = 1, limit = 10, code, name, status, category, icon, startDateFrom, startDateTo, endDateFrom, endDateTo } = filterDto;
    const skip = (page - 1) * limit;

    const where: Prisma.ProjectWhereInput = {};

    if (code) {
      where.code = {
        contains: code,
        mode: 'insensitive',
      };
    }

    if (name) {
      where.name = {
        contains: name,
        mode: 'insensitive',
      };
    }

    if (status) {
      where.status = status;
    }

    if (category) {
      where.category = {
        contains: category,
        mode: 'insensitive',
      };
    }

    if (icon) {
      where.icon = {
        contains: icon,
        mode: 'insensitive',
      };
    }

    if (startDateFrom || startDateTo) {
      where.startDate = {};
      if (startDateFrom) {
        where.startDate.gte = new Date(startDateFrom);
      }
      if (startDateTo) {
        where.startDate.lte = new Date(startDateTo);
      }
    }

    if (endDateFrom || endDateTo) {
      where.endDate = {};
      if (endDateFrom) {
        where.endDate.gte = new Date(endDateFrom);
      }
      if (endDateTo) {
        where.endDate.lte = new Date(endDateTo);
      }
    }

    const [data, total] = await Promise.all([
      this.prisma.project.findMany({
        where,
        skip,
        take: limit,
        select: {
          id: true,
          code: true,
          name: true,
          description: true,
          status: true,
          startDate: true,
          endDate: true,
          category: true,
          icon: true,
          isShared: true,
          createdAt: true,
          owner: {
            select: {
              id: true,
              firstName: true,
              lastName: true,
              email: true,
            },
          },
          company: {
            select: {
              id: true,
              name: true,
            },
          },
        },
        orderBy: {
          createdAt: 'desc',
        },
      }),
      this.prisma.project.count({ where }),
    ]);

    return {
      data,
      meta: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  async findOne(id: string) {
    const project = await this.prisma.project.findUnique({
      where: { id },
      include: {
        owner: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
          },
        },
        company: {
          select: {
            id: true,
            name: true,
          },
        },
        members: {
          select: {
            id: true,
            user: {
              select: {
                id: true,
                firstName: true,
                lastName: true,
                email: true,
              },
            },
            cargo: {
              select: {
                id: true,
                name: true,
              },
            },
            joinedAt: true,
          },
        },
      },
    });

    if (!project) {
      throw new NotFoundException(`Proyecto con ID ${id} no encontrado`);
    }

    return project;
  }

  async update(id: string, updateProjectDto: UpdateProjectDto) {
    const existingProject = await this.findOne(id);

    if ('code' in updateProjectDto && updateProjectDto.code) {
      const existingProjectByCode = await this.prisma.project.findUnique({
        where: { code: updateProjectDto.code },
      });

      if (existingProjectByCode && existingProjectByCode.id !== id) {
        throw new ConflictException('El código del proyecto ya existe');
      }
    }

    const { startDate, endDate, ...rest } = updateProjectDto;

    const updatedProject = await this.prisma.project.update({
      where: { id },
      data: {
        ...rest,
        ...(startDate && { startDate: new Date(startDate) }),
        ...(endDate && { endDate: new Date(endDate) }),
      },
      include: {
        owner: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
          },
        },
        company: {
          select: {
            id: true,
            name: true,
          },
        },
      },
    });

    if (
      'isShared' in updateProjectDto &&
      updateProjectDto.isShared === true &&
      updatedProject.companyId
    ) {
      const companyUsers = await this.prisma.user.findMany({
        where: {
          companyId: updatedProject.companyId,
        },
        select: {
          id: true,
        },
      });

      const currentMembers = await this.prisma.projectMember.findMany({
        where: { projectId: id },
        select: { userId: true },
      });

      const currentMemberIds = new Set(currentMembers.map((m) => m.userId));

      const membersToCreate = companyUsers
        .filter(
          (user) =>
            user.id !== updatedProject.ownerId &&
            !currentMemberIds.has(user.id),
        )
        .map((user) => ({
          projectId: id,
          userId: user.id,
        }));

      if (membersToCreate.length > 0) {
        await this.prisma.projectMember.createMany({
          data: membersToCreate,
        });
      }
    }

    return updatedProject;
  }

  async remove(id: string) {
    await this.findOne(id);

    return this.prisma.project.delete({
      where: { id },
    });
  }
}
