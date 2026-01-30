const { PrismaClient } = require('@prisma/client');
const bcrypt = require('bcryptjs');

const prisma = new PrismaClient();

async function testLogin() {
  console.log('Testing login credentials...\n');

  const testAccounts = [
    { email: 'admin@sgspro.com', password: 'admin123' },
    { email: 'owner@demo.com', password: 'password123' },
    { email: 'learner@demo.com', password: 'password123' },
  ];

  for (const account of testAccounts) {
    console.log(`\nTesting: ${account.email}`);
    
    const user = await prisma.user.findUnique({
      where: { email: account.email },
      include: { organization: true }
    });

    if (!user) {
      console.log(`❌ User not found`);
      continue;
    }

    console.log(`✓ User found: ${user.firstName} ${user.lastName}`);
    console.log(`  Role: ${user.role}`);
    console.log(`  Active: ${user.isActive}`);
    console.log(`  Organization: ${user.organization?.name || 'None'}`);
    
    const passwordMatch = await bcrypt.compare(account.password, user.password);
    console.log(`  Password match: ${passwordMatch ? '✓ YES' : '❌ NO'}`);
  }

  await prisma.$disconnect();
}

testLogin().catch(console.error);
