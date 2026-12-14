Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230644;
	b=ZlgbSkYplKHRALnMGJQENaq9HqFy3lermKxjPtE8vbhOXIsQxHGsRayDCbCMIjTdndgs
	 LpsA9l+AeB1onvEPmeCLoQ5CHpqumZB9Trg6pdXyqNar9tRX2Arq3sVJnDhxwQAK04Tdp
	 FMTrBZcFjtkivw9EkVV2HxCNtPzuWEpNNPvRFmlHMpti4UVG9IfVoigRUtTYkIaQWCf/o
	 kpHK4yxPqLwOl6K7EpcPdk6BjElB68BF/zQ6kHDmjOPght/Ef8FHekUvD3Fr/46WRRe8y
	 T9wRF44V4yoyx8Ru2OwY/dCIES/LqnWX1sSjnUo8MVvls//sGH4OCntdj++yEh50ndA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230644;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4tKg770T5hd1pOJOKWmNsWC3GUGDFios5ylRMnMnU4Y=;
	b=hpLCsI25aIvA3VkY7otQQq9GL28cR687WuQ0uUpfrYhdoStyvhEMjhw71HH1G2fUesDC
	 v+Uhxc8t7x7DK1j7UzbBoCSPQQUjSh2RdBpuTzRHjsCNbwhxQwjirECBLTqazkBObO7dm
	 GK3Fjphc8AcnUskCLh/uB0ClwpWUqNXS/p8e3wWwoXgu6YRxVb1UhhXoJmt73l1tnE4LP
	 obeix3l05VhZHjsFKdu/Ayjtr+FdeGmpqdxxgmVR3V8rEtv+fC59uONUEKio4jy9FaEjJ
	 ziUaFeabIaYLxahh2z+SCBUh8tEDFaXVkWizssmmBRGoogRBCexIiNyMsF+JW3x4f9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I94vibDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375AC606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I94vibDE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230644;
	b=wsvRuOJofHkFHR4NYqyYifQqFHRctnh/PSQh2q19vnXt0W6jZP5ShQgjGDL4Zn+0DdgE
	 OJYC0uwrfvUoqIjgeUp7u0Z1x8iiM67BwdFIdFPXKu8bK2UcenAlQhlbqM5EDWMNWXqG5
	 prcJXJHCUsSfhCB+YZWr3rrwRVqn5r+HVQrk0f4nv1tlEu5P2O2Rza+Ln8aMahLbmNUeM
	 OrMdrhm6NqeRms90Yn6T2WMlcVd73tfFYZ/2LbSgd6xXdi2aHQpfs0wJqkysczxfNDnt+
	 4ooBa2UW87dJElmJI3OJkcMUbRhCN+rll7iaK0wpS2ICJOrn7c3RPXl5hGMNdhMrZxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230644;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4tKg770T5hd1pOJOKWmNsWC3GUGDFios5ylRMnMnU4Y=;
	b=Hx8xXdfptNzCkjKAgY4PQh9i03fFn4b86erLTyjfhnGHbvjP9Ey5X4Yk8DCPRa8vTxOX
	 oZ9ffZfhkbkdPicWUvCeq/dY+ONlqFQISQ97EKVvw6Mbz26WiotEMRTbs/ECz9PqgNBek
	 LVHRsH+04gSWrooWorDlKP9qMccz6FV/PwBK0HjGDhZK25K5w9YlMLKOoS1e8diDgwvrf
	 F24R8glE1zu2UrKKne+oKiOrPCGyuR78s1516N50YYouRFQobthAeXI7WPUGwZIvC5cCY
	 nGHpXrtjnpMpYWvxW5Cl8z7G6xLnBQgqCwRTYtA7IcbZf9B5QpEyqVDoVkNfsQuYzPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7AB131F01566;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230644;
	bh=4tKg770T5hd1pOJOKWmNsWC3GUGDFios5ylRMnMnU4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I94vibDElFvhRYf4J9hVq+YB8sdKuXTZjah4b5jhxDpDSKhRJKJq7PJqI4EDhs/Wg
	 pPlZhiDrxEtnR96qEvrnFdwZQekRpHLlHC3h4VmHtGqOBQ0fsoVtVSfj7/R2ebyg2P
	 8J+cYWBF+C/31zMd/mEfptI9ypitGMjdvbOajHVLSispYQoJMZu0YeFB46bBj8iJuM
	 D50yiwqoAIZSbBGMgmWKjhSPlttR4Q0mJ04dCGHeF4xKsXHJHtdGD71FcHOb4zvO3C
	 +Wj2S9MxSJEetNMD8glT+oWMCW7l4b5NsCJdMN/bd72ndz0598EZQwkXG2XD5juDl9
	 gDcnlvxa/OcQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BBA0539F9;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:04 +0800
Subject: [PATCH 4/8] iio: accel: adxl372: check the FIFO count in
 adxl372_trigger_handler()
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
Message-Id: <20261214-iio-register-value-checks-v1-4-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
In-Reply-To: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Jagath Jog J <jagathjog1996@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1451;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=LfOUT4NxEv3AZGQ/9rtKA/ETAAp0LTexro4FXf7V80U=;
 b=1UbEZgYQPsJXHvElB1kdpq1ZVX0fKjIZdgHx1e3UsO63gAmnIAL1vDRlH4/P0e2KR+CKSQ5N+
 6MFGifttcoLAP/RyIrEUOe481uOHhW5t2cjSkZbS01SWj5PBJbnm+iH
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

adxl372_trigger_handler() reads the 10-bit FIFO_ENTRIES count, subtracts
one sample set and reads the rest into fifo_buf, which holds 512
samples. A count that leaves more than 512 samples writes past the
buffer. A count below the set size wraps and does the same. The chip
reports at most 512 entries and sets FIFO_FULL only when the count
reaches the watermark, so this needs a chip or bus that returns a value
it should not.

Skip the FIFO read when the count is out of range.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan and UBSan. Not tested on
hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/accel/adxl372.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
index a880ff4bfce1..7ec9bc6b249a 100644
--- a/drivers/iio/accel/adxl372.c
+++ b/drivers/iio/accel/adxl372.c
@@ -713,6 +713,10 @@ static irqreturn_t adxl372_trigger_handler(int irq, void  *p)
 
 	if (st->fifo_mode != ADXL372_FIFO_BYPASSED &&
 	    ADXL372_STATUS_1_FIFO_FULL(status1)) {
+		if (fifo_entries < st->fifo_set_size ||
+		    fifo_entries > ADXL372_FIFO_SIZE)
+			goto err;
+
 		/*
 		 * When reading data from multiple axes from the FIFO,
 		 * to ensure that data is not overwritten and stored out

-- 
2.34.1


