import { getAllPosts } from "@utils/blogUtils";

export async function GET() {
  const posts = await getAllPosts();
  const index = posts
    .filter((p) => !p.data.draft)
    .map((p) => ({
      slug: p.slug,
      title: p.data.title,
      description: p.data.description || "",
      categories: p.data.categories || [],
      tags: p.data.tags || [],
      pubDate: p.data.pubDate,
    }));

  return new Response(JSON.stringify(index), {
    headers: { "Content-Type": "application/json" },
  });
}
