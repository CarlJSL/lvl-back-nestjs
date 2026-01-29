import { Injectable, NotFoundException, ConflictException } from '@nestjs/common';
import { CreateCargoDto } from './dto/create-cargo.dto';
import { UpdateCargoDto } from './dto/update-cargo.dto';
import { PrismaService } from '../../database/prisma/prisma.service';
import { PaginationDto, PaginatedResponse } from '../../common/dto/pagination.dto';

@Injectable()
export class CargosService {
  constructor(private prisma: PrismaService) {}

  async create(createCargoDto: CreateCargoDto) {
    const existingCargo = await this.prisma.cargo.findUnique({
      where: { name: createCargoDto.name },
    });

    if (existingCargo) {
      throw new ConflictException('El cargo ya existe');
    }

    return this.prisma.cargo.create({
      data: createCargoDto,
    });
  }

  async findAll(paginationDto: PaginationDto): Promise<PaginatedResponse<any>> {
    const { page = 1, limit = 10, skip } = paginationDto;

    const [data, total] = await Promise.all([
      this.prisma.cargo.findMany({
        skip,
        take: limit,
        include: {
          _count: {
            select: {
              projectMembers: true,
            },
          },
        },
        orderBy: {
          name: 'asc',
        },
      }),
      this.prisma.cargo.count(),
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
    const cargo = await this.prisma.cargo.findUnique({
      where: { id },
      include: {
        projectMembers: {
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
            project: {
              select: {
                id: true,
                name: true,
                code: true,
              },
            },
          },
        },
      },
    });

    if (!cargo) {
      throw new NotFoundException(`Cargo con ID ${id} no encontrado`);
    }

    return cargo;
  }

  async update(id: string, updateCargoDto: UpdateCargoDto) {
    // Verificar que el cargo existe
    await this.findOne(id);

    // Si se actualiza el nombre, verificar que no esté en uso
    if (updateCargoDto.name) {
      const existingCargo = await this.prisma.cargo.findUnique({
        where: { name: updateCargoDto.name },
      });

      if (existingCargo && existingCargo.id !== id) {
        throw new ConflictException('El cargo ya existe');
      }
    }

    return this.prisma.cargo.update({
      where: { id },
      data: updateCargoDto,
    });
  }

  async remove(id: string) {
    await this.findOne(id);

    return this.prisma.cargo.delete({
      where: { id },
    });
  }
}
