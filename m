Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269689;
	b=pX0CiHVZqVMVNVcVh9D1u9eYH0R6vLqKLHLCrF2tu999V4rTUoPP85lJMZ+z2jlev5sU
	 SKGhK+91lzKAcCSa30yUULlFKaHqW4SV4uWOjKz+Qz23FLPhe/+o/9Fmm6RweQMUn2fOI
	 5TOkiErhNtAi5AUO5ZrE82IzH1poK8hVPR+E/J7ri7UhA1zmVrOimLVsPMG+x8OV7hD+F
	 vlY3x4yclZjqdWbPtLowxlg24eMTiCwNs5okHfnqGTi0ckBxJRnxzOwwxufAD6QzjPW6y
	 rtsLv2sVu7ZUx7hv3oMY9ScTboYoSwAlWrCrYjAGk3ipl3L8hDGisMdE+iPFeyz5zcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269689;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VP4tPoGsxcDWJPVTHQYanvCXPndtcNF0a9zU/hQGf7M=;
	b=lWsY4t2pYulZvgj6H0GTy860LOd9QMfg6A0O9bhvgt2b8RPhEc/RrR81LTkGbozRNeWx
	 DglNpNx3B1nB9nyaD5SHyFHJWowRuhEx4Oev+vaHnKcS/SC53/tFBGAFnxTM03sg7120z
	 qYOnXgH7/T8WqWNohj1YLTMZYySytaq4w+sOlu4IKQlygfaA9pW+/naepw5kKiAZNGsX8
	 1lb1/LgclptAHBiigEiZAo2B12Gpo/h+0d29gQFpvCktbWWp58/kTBffvEaE+3Tv1b9M4
	 QXuqs8GzeyLOTn5uj3hspEuaC1rjlaA72DodEBfQx2lpKwquq1Km+Dk+xUBSNFd+OyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS44irF4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3105D606A31A;
	Sat, 26 Dec 2026 07:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS44irF4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798269688;
	b=SeOhEryz1pgi5Y/jjZLcaqLbWxsYXqEPFjnEOhFdt85c3IuZhVQ36vjYt3eRsnfLHwV/
	 sSakec1yGyHnsQ7TTPqZEvqpEwOwahw+nuk0FC4uTw9dFaPzdCpnfFN0ZrPueKKLnzCcG
	 /MhT/e2eLJ6JvVhQC+WFKyir3bajOiz58Q+QaozOUDYW24XEmt6KfcM0AnmqQagX/K1x+
	 TRoFd6VXq9PoQN8OPaXN5klpFz9hHwjfy1HCw18wC7aLnrtsLvaT+VZGhk8+tfCSK5nmQ
	 fuh72j5eZTlKqJPq2UClfvKQTfPxBNSB6PnaMRWV829N1xDZd+xmn+iEpFZvUhOiBsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798269688;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VP4tPoGsxcDWJPVTHQYanvCXPndtcNF0a9zU/hQGf7M=;
	b=OCZ5U/xi/XNBF45p6iCm5QX0QUrgcH1PxRmnbV/qufMo/i9K5g1qowd7d1ljK8kM2MFv
	 T2gHqJ5GbPQkfhFjTNsLvFpS5fNYTVKBC2P0m4ZEQjVWHm3QligvIUd6/XFQpuONWtOOk
	 Wj/RUyiFz49NaNRq9yyxSdqSP59085UXDtDbzAIApO90g0s/7UVmS/ZWSCa6C/wW8c5ZL
	 F+y2SzcHHWvWBfUkkxb8hymBvnAqDGYlU/j/kfKvBaKhzz1HgL1q4X0FqAT+fxz32oB8l
	 aCEfH07HFY2U15Ly5nT6nwAK2NuH2+nJhOP351+113PjO/Bqj/NzLjr4CMkdrbj9uLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 377981F000D9;
	Sat, 26 Dec 2026 07:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798269688;
	bh=VP4tPoGsxcDWJPVTHQYanvCXPndtcNF0a9zU/hQGf7M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cS44irF4mn4RmdysMxI/NkBkrYYR6axEyOjlgPjcNT6msYHBhUtjwvXt+3/QR2y/D
	 GMjr0hpupPEw0+EX0OxmL4X3oQXzv4uUUtSr3qHgrPDB6AYCq12SdXwLxzPVlqpfHp
	 1kbrMY2vjnD4Hur+4c+v0CGGv3qlzQ8lQVyemBRDGYlsAlFs/Ad8+sB5uIYUhvGxV3
	 r9/WnQijdImUAVzzRPDtoKe/34PjmMlANk1iWkEKAYZuM6ZOkLjaAIxvk/u6lFNCxM
	 hThDA1JOfoRlQt+UiPjRCwVVlVpLb0nw6K6cxESmGOKh2oRq5/WFv39z+zxD/m35VN
	 Poe3k6Ppsq/5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B7E057B7B;
	Sat, 26 Dec 2026 07:21:27 +0000 (UTC)
From: Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 15:21:22 +0800
Subject: [PATCH] staging: iio: frequency: ad9834: remove unnecessary else
 after return
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-my-iio-work-v1-1-cbf7efbe0d56@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AM7WKuYq4kDi2Q9FIAmqR3
 L3gO8C7kDWZZni6kHS3bHGFJ1cRwmdc38o2wRPkIY0TaXj5sVnkI6YvP7Vuu5e4LoQJFWFLOtt
 5b/1Qyh9EGURrXQAAAA==
X-Change-ID: 20261226-my-iio-work-3e4795219ccd
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 linux-staging@lists.linux.dev, 
 Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798269686; l=1504;
 i=rjbalala.thefrontier@gmail.com; s=20261226; h=from:subject:message-id;
 bh=e+TRtOS/trxvwyLqTenOMyoIyaGtJejDmdd5IfcmzAo=;
 b=0LCUaIBHCCVTZdr01JiXnztyiGq5PoJK+uRkhtBosanwBN3Snq/eNV4aDd2YUSfM8jhzuK6mv
 SNjg9XoF3rYDBLYKKds8wX6VtHoi5omKKrTbvJ6PQolFJze7yhvCZNH
X-Developer-Key: i=rjbalala.thefrontier@gmail.com; a=ed25519;
 pk=s3HXxlLBzG3qmaiRTitDiqOwxXR3yGnMA9nGlBePHxY=
X-Endpoint-Received: by B4 Relay for
 rjbalala.thefrontier@gmail.com/20261226 with auth_id=1996
X-Original-From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Reply-To: rjbalala.thefrontier@gmail.com
Content-Transfer-Encoding: 7bit

From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>

Remove a redundant else branch after returning -EINVAL when
configuring the triangle wave mode, and unify the common AD9834_MODE
bit assignment. This fixes a checkpatch.pl warning and simplifies
control flow without changing any behavior.

Signed-off-by: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
---
 drivers/staging/iio/frequency/ad9834.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/iio/frequency/ad9834.c b/drivers/staging/iio/frequency/ad9834.c
index 9cb1fcbcb1ba..b681c0884523 100644
--- a/drivers/staging/iio/frequency/ad9834.c
+++ b/drivers/staging/iio/frequency/ad9834.c
@@ -259,14 +259,12 @@ static ssize_t ad9834_store_wavetype(struct device *dev,
 			if (is_ad9833_7)
 				st->control &= ~AD9834_OPBITEN;
 		} else if (sysfs_streq(buf, "triangle")) {
-			if (is_ad9833_7) {
+			if (is_ad9833_7)
 				st->control &= ~AD9834_OPBITEN;
-				st->control |= AD9834_MODE;
-			} else if (st->control & AD9834_OPBITEN) {
+			else if (st->control & AD9834_OPBITEN)
 				return -EINVAL;	/* AD9834 reserved mode */
-			} else {
-				st->control |= AD9834_MODE;
-			}
+
+			st->control |= AD9834_MODE;
 		} else if (is_ad9833_7 && sysfs_streq(buf, "square")) {
 			st->control &= ~AD9834_MODE;
 			st->control |= AD9834_OPBITEN;

---
base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
change-id: 20261226-my-iio-work-3e4795219ccd

Best regards,
-- 
Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>


