-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "Alunos" (
    "id" SERIAL NOT NULL,
    "rm" TEXT NOT NULL,
    "nome" TEXT NOT NULL,
    "serie" INTEGER NOT NULL,
    "email" TEXT NOT NULL,
    "cpf" TEXT NOT NULL,
    "senha" TEXT NOT NULL,

    CONSTRAINT "Alunos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Coordenadores" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "cpf" TEXT NOT NULL,
    "senha" TEXT NOT NULL,

    CONSTRAINT "Coordenadores_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Professores" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "telefone" TEXT NOT NULL,
    "disciplina" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "cpf" TEXT NOT NULL,
    "senha" TEXT NOT NULL,
    "coordenadorId" INTEGER NOT NULL,

    CONSTRAINT "Professores_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Responsaveis" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "telefone" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "cpf" TEXT NOT NULL,
    "senha" TEXT NOT NULL,
    "alunoId" INTEGER NOT NULL,

    CONSTRAINT "Responsaveis_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Atividades" (
    "id" SERIAL NOT NULL,
    "materia" TEXT NOT NULL,
    "titulo" TEXT NOT NULL,
    "descricao" TEXT NOT NULL,
    "dataEntrega" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'Pendente',
    "alunoId" INTEGER NOT NULL,
    "professorId" INTEGER NOT NULL,

    CONSTRAINT "Atividades_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Alunos_rm_key" ON "Alunos"("rm");

-- CreateIndex
CREATE UNIQUE INDEX "Alunos_email_key" ON "Alunos"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Alunos_cpf_key" ON "Alunos"("cpf");

-- CreateIndex
CREATE UNIQUE INDEX "Coordenadores_email_key" ON "Coordenadores"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Coordenadores_cpf_key" ON "Coordenadores"("cpf");

-- CreateIndex
CREATE UNIQUE INDEX "Professores_email_key" ON "Professores"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Professores_cpf_key" ON "Professores"("cpf");

-- CreateIndex
CREATE UNIQUE INDEX "Responsaveis_email_key" ON "Responsaveis"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Responsaveis_cpf_key" ON "Responsaveis"("cpf");

-- AddForeignKey
ALTER TABLE "Professores" ADD CONSTRAINT "Professores_coordenadorId_fkey" FOREIGN KEY ("coordenadorId") REFERENCES "Coordenadores"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Responsaveis" ADD CONSTRAINT "Responsaveis_alunoId_fkey" FOREIGN KEY ("alunoId") REFERENCES "Alunos"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Atividades" ADD CONSTRAINT "Atividades_alunoId_fkey" FOREIGN KEY ("alunoId") REFERENCES "Alunos"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Atividades" ADD CONSTRAINT "Atividades_professorId_fkey" FOREIGN KEY ("professorId") REFERENCES "Professores"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
