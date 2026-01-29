import { IsNotEmpty, IsString } from 'class-validator';

export class CreateProjectMemberDto {
  @IsString()
  @IsNotEmpty()
  userId: string;

  @IsString()
  @IsNotEmpty()
  projectId: string;

  @IsString()
  @IsNotEmpty()
  cargoId: string;
}
