import { Injectable, NotFoundException, ConflictException } from '@nestjs/common';
import { CreateProjectMemberDto } from './dto/create-project-member.dto';
import { UpdateProjectMemberDto } from './dto/update-project-member.dto';
import { PrismaService } from '../../database/prisma/prisma.service';
import { PaginationDto, PaginatedResponse } from '../../common/dto/pagination.dto';

@Injectable()
export class ProjectMembersService {
  constructor(private prisma: PrismaService) {}

  async create(createProjectMemberDto: CreateProjectMemberDto) {
    // Verificar que el usuario existe
    const user = await this.prisma.user.findUnique({
      where: { id: createProjectMemberDto.userId },
    });

    if (!user) {
      throw new NotFoundException(`Usuario con ID ${createProjectMemberDto.userId} no encontrado`);
    }

    // Verificar que el proyecto existe
    const project = await this.prisma.project.findUnique({
      where: { id: createProjectMemberDto.projectId },
    });

    if (!project) {
      throw new NotFoundException(`Proyecto con ID ${createProjectMemberDto.projectId} no encontrado`);
    }

    // Verificar que el cargo existe
    const cargo = await this.prisma.cargo.findUnique({
      where: { id: createProjectMemberDto.cargoId },
    });

    if (!cargo) {
      throw new NotFoundException(`Cargo con ID ${createProjectMemberDto.cargoId} no encontrado`);
    }

    // Verificar que el usuario no esté ya en el proyecto
    const existingMember = await this.prisma.projectMember.findUnique({
      where: {
        userId_projectId: {
          userId: createProjectMemberDto.userId,
          projectId: createProjectMemberDto.projectId,
        },
      },
    });

    if (existingMember) {
      throw new ConflictException('El usuario ya es miembro de este proyecto');
    }

    return this.prisma.projectMember.create({
      data: createProjectMemberDto,
      include: {
        user: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
          },
        },
        project: {
          select: {
            id: true,
            name: true,
            code: true,
          },
        },
        cargo: {
          select: {
            id: true,
            name: true,
          },
        },
      },
    });
  }

  async findAll(paginationDto: PaginationDto): Promise<PaginatedResponse<any>> {
    const { page = 1, limit = 10, skip } = paginationDto;

    const [data, total] = await Promise.all([
      this.prisma.projectMember.findMany({
        skip,
        take: limit,
        include: {
          user: {
            select: {
              id: true,
              firstName: true,
              lastName: true,
              email: true,
            },
          },
          project: {
            select: {
              id: true,
              name: true,
              code: true,
            },
          },
          cargo: {
            select: {
              id: true,
              name: true,
            },
          },
        },
        orderBy: {
          joinedAt: 'desc',
        },
      }),
      this.prisma.projectMember.count(),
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
    const projectMember = await this.prisma.projectMember.findUnique({
      where: { id },
      include: {
        user: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
            phoneNumber: true,
          },
        },
        project: {
          select: {
            id: true,
            name: true,
            code: true,
            status: true,
          },
        },
        cargo: {
          select: {
            id: true,
            name: true,
            description: true,
          },
        },
      },
    });

    if (!projectMember) {
      throw new NotFoundException(`Miembro del proyecto con ID ${id} no encontrado`);
    }

    return projectMember;
  }

  async update(id: string, updateProjectMemberDto: UpdateProjectMemberDto) {
    await this.findOne(id);

    if (updateProjectMemberDto.cargoId) {
      const cargo = await this.prisma.cargo.findUnique({
        where: { id: updateProjectMemberDto.cargoId },
      });

      if (!cargo) {
        throw new NotFoundException(`Cargo con ID ${updateProjectMemberDto.cargoId} no encontrado`);
      }
    }

    return this.prisma.projectMember.update({
      where: { id },
      data: updateProjectMemberDto,
      include: {
        user: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
          },
        },
        project: {
          select: {
            id: true,
            name: true,
            code: true,
          },
        },
        cargo: {
          select: {
            id: true,
            name: true,
          },
        },
      },
    });
  }

  async remove(id: string) {
    await this.findOne(id);

    return this.prisma.projectMember.delete({
      where: { id },
    });
  }

  // Método adicional para obtener miembros por proyecto
  async findByProject(projectId: string, paginationDto?: PaginationDto): Promise<PaginatedResponse<any>> {
    const { page = 1, limit = 10, skip } = paginationDto || {};

    const [data, total] = await Promise.all([
      this.prisma.projectMember.findMany({
        where: { projectId },
        skip,
        take: limit,
        include: {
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
        },
        orderBy: {
          joinedAt: 'desc',
        },
      }),
      this.prisma.projectMember.count({ where: { projectId } }),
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

  // Método adicional para obtener proyectos por usuario
  async findByUser(userId: string, paginationDto?: PaginationDto): Promise<PaginatedResponse<any>> {
    const { page = 1, limit = 10, skip } = paginationDto || {};

    const [data, total] = await Promise.all([
      this.prisma.projectMember.findMany({
        where: { userId },
        skip,
        take: limit,
        include: {
          project: {
            select: {
              id: true,
              name: true,
              code: true,
              status: true,
            },
          },
          cargo: {
            select: {
              id: true,
              name: true,
            },
          },
        },
        orderBy: {
          joinedAt: 'desc',
        },
      }),
      this.prisma.projectMember.count({ where: { userId } }),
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
}
