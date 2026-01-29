import { IsNotEmpty, IsOptional, IsString } from 'class-validator';

export class CreateCargoDto {
  @IsString()
  @IsNotEmpty()
  name: string;

  @IsString()
  @IsOptional()
  description?: string;
}
