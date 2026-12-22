Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797937864;
	b=c4/W5TvjTtPLYXL8gOlOetSzgWip7MvtsvzRacAe3dSjATKhJVEIsqb1ZYe7Ici4bh74
	 KEaw3UOrFrSFRkGtvEwzHj4lQ3g7RfIym2Q+hipIOSgWs5OK38qIZOpunC4FkcQEYNyI2
	 RSOUfeBlKHtPzPOCmx4pt0rs5MJdMwhTXy2f2p7tN3dimbuTxu33tR3wXG8e8sNPNQ5pM
	 H8L/TCMR8SZZNWMyde5jsaXjgsOHWJ+CeSybldFg+vlpc/FQ/GuXwgbEeUxpkVd1BSVjn
	 nr4AwC0fJOUAVyxi+MDxzasoWKqTstQ5CQ7ssMZT2+qkAA5mwn2ZIcfV9+eDRy5RU4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937864;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KZ+zoVJVpxA0MGmDbIPwPMUsqEaEEfzxmrjP2A0WrQk=;
	b=o138eqmHyTittzVKNDBK4HQPBKSD/cD0uxnUnK2XV9eEShjG6Eu+fv7QY4ZGxsdk5L02
	 vwK4YZEaT5y5BXYaddMSWZDitE4h4L8A8o/gRpc61or6ptTqqAiWcad6sSO/pAQEBByfs
	 VnMVdG/BZvpiASHywknCb6JwlF7mgKQR+m/tcBaj51nJQXy3e6snBc2xrBI8m1a8FMHeY
	 KMffvddI4InPzFo6HIBaREOD2WgoVVxtFrTZFo2WJU7zzwtuAE4k8hzqGwf+FfXcF36fG
	 WNFiaNPwNyKduhS4fbNjcAU/a61rJPuCydFc/sq9Or0Lp+Pnlozya3wKrjpfBadRJaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWSpoPOC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D96606A334;
	Tue, 22 Dec 2026 11:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWSpoPOC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797937863;
	b=HOTx8VjUU+7qHrL+TtBKG5j27wkNAuOMbTtHpLX2xdqPv32Tjrtl1L5l8j4VTFIU9sve
	 4rc1H39XWdW/jNoD0ERWNaRYTkyKf9qRn/HhcyGTV536zbcALkX+/mxkHSdIf0P4OQwC5
	 kkJ3iM9MEallhILCyE40YhSQAyUPVto6qhUTRvvfxCg4nYkLY2lppMK+n7ASwVOWheZek
	 T03EoPa0epQMsrTaTKMKgwiQoMkRX8ZcrkT5Mm4odetzrxc4q2Z4oUmbTmUP/qG1PF7aZ
	 pNYFiUkKsoJggyr3riOJd9PWjzpkdSorWPpAim6D55rry8n+nxDfDLaWavDwHLwrTWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797937863;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KZ+zoVJVpxA0MGmDbIPwPMUsqEaEEfzxmrjP2A0WrQk=;
	b=hGNeAwRDAo5PgrRv2AwhaLYgIga41bjPG+Vk1IluSw/TcSQbHQFkG3YOiylvcPsU2Zde
	 We+cCZo8gxIOX0ZTOZ7PsIejLWWiFgi2ExiGNTLqDfRJKafzStQL+iNdMkFOvypPPEjtx
	 fIQbRrOD+F1Jz4zzzR/iZDAwTTGObk1WB8ig2NMIgMOK11xufFvyCMYfZbQlobdtUdk2Y
	 6AaX9r37ZSW516kz43DhWwLi4F0UvdANeZ8Zur3oXGG+5E0j5gu/VzT1J9LCnkDZCZE67
	 Rovn9lK3WW/eKbqoHuNhr+IUR5jY4e0BP7o1AXQ/rEzJQwl0R810OPgiFm5uhr544kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31D5C1F000D9;
	Tue, 22 Dec 2026 11:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937863;
	bh=KZ+zoVJVpxA0MGmDbIPwPMUsqEaEEfzxmrjP2A0WrQk=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=KWSpoPOC203pJNRta1hHD3EWQAW7kDerYqHNzlAo8oyYxC9w4v0ru4GnLxs6sCvkR
	 //3ilAumlf/RSJ9/GsAyp/QjpQlEycTsB/maV4SbOeNbxg8RZP+yGqvhearatw5LAn
	 KQd3PNH+X6EgTSgDVmZwj+5pvOGxAyqYFlzDsG7UhdPdMOYdSptDifw1XoDauIiXi6
	 OTC5zbaRc9zphUe5dDZUPUdKiJ0GeCxf/4WjvO3d7qfVuOt3LcC94hAMdmW1h4ZhN2
	 g7F20wwEOP1OzW7SEdOpGmE7qNM9AVv/GlhkLRC/QuChXAiOzPeVV1Nm8+HKv0eCOa
	 PTsNufwIUegQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 736E25674B;
	Tue, 22 Dec 2026 11:11:02 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with
 info_exist_lock
Date: Tue, 22 Dec 2026 19:11:01 +0800
Message-ID: <20261222111101.389-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937861; l=2646;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=MyaYM+wpxTztl9APNnxfNPh0LLsShuC9mRR9erX1lIM=;
 b=NtePg60jfVgbWqAqfkPPr5u6LaadP7zUSqiyfbVuV/fjeU+4C4iXMdAJ13McyuRBqOuVT30T7
 wHAeHEihFf8DB2HskMZAT3sl3BwtTBGkkWdBWA++TC9gH5g0zoqjU4+
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

iio_device_unregister() disables all buffers and sets indio_dev->info to
NULL under iio_dev_opaque->info_exist_lock so that open file descriptors
cannot invoke driver callbacks after device removal.

However, iio_buffer_read() calls iio_buffer_ready() ->
iio_buffer_flush_hwfifo() without holding info_exist_lock. Even though
iio_buffer_ready() performs a lockless check on indio_dev->info and
iio_buffer_is_active(buf), a concurrent iio_device_unregister() can clear
indio_dev->info right before iio_buffer_flush_hwfifo() dereferences
indio_dev->info->hwfifo_flush_to_buffer:

  KASAN: null-ptr-deref in range [0x00000000000000a0-0x00000000000000a7]
  RIP: 0010:iio_buffer_ready+0x1e2/0x2b0
  Call Trace:
   iio_buffer_read+0x2ec/0x6c0
   vfs_read+0x16e/0xb70
   ksys_read+0xf4/0x1c0

For drivers that implement .hwfifo_flush_to_buffer, the same race also
allows the callback to run concurrently with buffer disable or after
iio_device_unregister() has returned and driver teardown has proceeded.

Serialize iio_buffer_flush_hwfifo() with info_exist_lock, checking that
indio_dev->info and its hwfifo_flush_to_buffer callback are still present
and that the buffer is still active under the lock.

iio_buffer_flush_hwfifo() is only reached from iio_buffer_read() in process
context with no locks held (iio_buffer_poll() passes to_flush = 0 and never
calls it), and driver hwfifo_flush_to_buffer callbacks only take
driver-private locks already nested under info_exist_lock.

Fixes: f4f4673b7535 ("iio: add support for hardware fifo")
Fixes: c6f67a1f55a7 ("iio: allow userspace to flush the hwfifo with non-blocking reads")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/iio/industrialio-buffer.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/industrialio-buffer.c b/drivers/iio/industrialio-buffer.c
index 4294101..1a5277f 100644
--- a/drivers/iio/industrialio-buffer.c
+++ b/drivers/iio/industrialio-buffer.c
@@ -82,9 +82,15 @@ static size_t iio_buffer_data_available(struct iio_buffer *buf)
 static int iio_buffer_flush_hwfifo(struct iio_dev *indio_dev,
 				   struct iio_buffer *buf, size_t required)
 {
-	if (!indio_dev->info->hwfifo_flush_to_buffer)
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+	if (!indio_dev->info || !indio_dev->info->hwfifo_flush_to_buffer)
 		return -ENODEV;
 
+	if (!iio_buffer_is_active(buf))
+		return 0;
+
 	return indio_dev->info->hwfifo_flush_to_buffer(indio_dev, required);
 }
 
-- 
2.43.0



