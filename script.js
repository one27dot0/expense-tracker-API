

async function main() {
  const users = await db.orm.public.User.select(
    "name",
    "amount",
    "time",
  )
    .limit(5)
    .all();

  console.log(users);

  await db.close();
}

main().catch((error) => {
  console.log(error);
  process.exit(1);
});
