import { Controller, Get, Post, Body, Patch, Param, Delete, Query } from '@nestjs/common';
import { ProjectMembersService } from './project-members.service';
import { CreateProjectMemberDto } from './dto/create-project-member.dto';
import { UpdateProjectMemberDto } from './dto/update-project-member.dto';
import { PaginationDto } from '../../common/dto/pagination.dto';

@Controller('project-members')
export class ProjectMembersController {
  constructor(private readonly projectMembersService: ProjectMembersService) {}

  @Post()
  create(@Body() createProjectMemberDto: CreateProjectMemberDto) {
    return this.projectMembersService.create(createProjectMemberDto);
  }

  @Get()
  findAll(@Query() paginationDto: PaginationDto) {
    return this.projectMembersService.findAll(paginationDto);
  }

  @Get('project/:projectId')
  findByProject(@Param('projectId') projectId: string, @Query() paginationDto: PaginationDto) {
    return this.projectMembersService.findByProject(projectId, paginationDto);
  }

  @Get('user/:userId')
  findByUser(@Param('userId') userId: string, @Query() paginationDto: PaginationDto) {
    return this.projectMembersService.findByUser(userId, paginationDto);
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.projectMembersService.findOne(id);
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() updateProjectMemberDto: UpdateProjectMemberDto) {
    return this.projectMembersService.update(id, updateProjectMemberDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.projectMembersService.remove(id);
  }
}
