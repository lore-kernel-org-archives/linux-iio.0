Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490221;
	b=CmSIQUoHkLwAGuVwvD23DgnalVTNi+zhm11RswcXtIYAvGK8prqfIOOyOlqCCyXLisDF
	 L53RKdqq5PopuUgQREi5JtpSijGea1JYS1K9cLtobjn6ksH4PZxqoXGKLyppGAT3qrIqd
	 ESLHzW1alkZt5/1au7k1d4l/OhvT17Pvn2ZAa6IS0mwmbabxu+nT5GS7jQpXvqk5sK6qO
	 peE5OC+IWBzI/Baw60iEIUi6oaIkobWMQYp1j/PtwyMNOv5A2yGhU4hybYqYp9FcK/xHn
	 z7fs5V0FV/Q4BWQhM6DVXqi43hy/brMMOa0Gwj/tyV09u6AyUPLnKqoPy3VrdxMxVCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490221;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8qkhXISEqGeCuJMXe4wnlWrL6cioZhEEBpQnNEYjr8o=;
	b=RAJaACfkzdp6ZxprCxJ5veyp/+KascEdtBvJi52tFY/T/NDeLU6P/KnwezA/FFlv2E+g
	 9bbKo2ueohwtO68IkdTD5ai6tH+5viaj8C5mXRn/XuVz0tGjwfN7uqDsSMlJMQU7ebxN3
	 iFxVvnQ1mpH4u2+r4MnOI2AAMVfdaF/dPVywLQKhmSLZJjquf4V94aQD8whD5SLEnNS5e
	 pPbwH1iYiDJxEbtdptAD3hkXAXoX1Eo1C/P4UJNhfo1Yar3YY9s8e3HjIuXjSfrJU75Lp
	 oNXPdZzgupk1NeCjl3h2Timb5xh38Wkefv7S8SGraq2HUjaF/S6aOEI1IJPtrFsqKaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlZRHV1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D992606A31F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 17:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlZRHV1T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490220;
	b=XZ0KzI1dsST/lhBWLOnU4ySVN/TZxYi2S16kowqWXBu6OL36J35qlGsBYdeRClYbvSYe
	 m6PKRMDnTKfwkJUMUkosxoPmG+9tIlrHwPMO0Y+j2FrIEqDc4FjmW+VXhKvtYwRlzHiZU
	 kfPpp635bNcbYTDPO0EsKwG7OqusEF+nNcxpbDyYh59MbUCFBrEhWI2EALKEOysnBkU/o
	 S4Udu3aY6BV3oKctd4k1HkEP6ZU3rbBG08dQRcOIplzVgvxYCkVwBrag6lsDBXP6VFJ+z
	 u14hRGdKFblXr1PgjwMpZht0Xq7dPgtxZiZ5EKj0eHcwW00II818SxwML0ZUt+U3M+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490220;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8qkhXISEqGeCuJMXe4wnlWrL6cioZhEEBpQnNEYjr8o=;
	b=NiiwF0geWyz14xBB30N6QuihuUTCbDAAI7q5QMyyXzHnNFSQp3j8jE5dfvV6lmGJR2cc
	 WdOwwNOhXBdQ88qJtIZZOOEjNtPB/7iYD3lR66reKQqjq2hFX2cFPIefHV8L7xQ5Uf0rw
	 POLKnh2tyR04q43zhrUKxfdfcDTf7VpysC1IhJ2HsOOk4Lp0XtIG4ZMeQILw2Qkz6kKnG
	 2bBqZTi844mvnxoXvH5S+MZhJHf1vPDug8bWicsvmhkG2FlsC9TeEU1akHyXaLPsTGOyV
	 rwckoBCcfbzmdNMOIu+xDn12KgI2ZLzqpFVR8D1ulWWU+vToThEkJWjCLoZy1QhII/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 540FA1F0092B;
	Sat,  5 Dec 2026 17:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490220;
	bh=8qkhXISEqGeCuJMXe4wnlWrL6cioZhEEBpQnNEYjr8o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SlZRHV1T1lrmjU6eUMpu+KfM2+o64fZHRd1se/EtC1N/kz/xMtd6EynFDHeXAgz3o
	 JkQA+8+Cdke265oJdYezNSIRK+XOKur1BnTnsrMIERzrD/hrVcZDUn8e8V0afHx4jk
	 8FhlwAC8kGJ32OSDkpsSK5JaM80KZN3Aoe2ANoanUgqtdQyZsaBH088v8zZB97YKkw
	 uqiZKTF5J5CI94UW3ATD1+LcQXUDmwTNYx87TMmH9uuAiWqtSw2FID8emtdIMih3Vw
	 1bPYoW5pZwjbWKaE1635n01VUH/bBGhSO6Z7GzfakcBE3eHG7q5kXTRtBkDIogHgAH
	 YecXM2rltXYlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96AEF503BF;
	Sat,  5 Dec 2026 17:03:39 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:03:39 +0800
Subject: [PATCH] iio: accel: adxl345: prevent FIFO buffer overflow in
 adxl345_fifo_transfer()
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
Message-Id: <20261206-adxl345-fifo-entries-v1-1-eb78a5a685d2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOpDFGsC/22MQQrCMBBFr1Jm7UAzsQG9irhIphM7IqkkVQqld
 zfRrcv3+e9tUCSrFDh3G2R5a9E5VTCHDnjy6SaoY2Wgnpyh3qEf14c9Dhg1zihpaTayOB6siZZ
 OBFV9Zom6frOX64/LK9yFl9Zqj+CLYMg+8dSmv9X2gX3/AAhLJyykAAAA
X-Change-ID: 20261206-adxl345-fifo-entries-ce6c531f3292
To: Jonathan Cameron <jic23@kernel.org>
Cc: Lothar Rubusch <l.rubusch@gmail.com>, linux-iio@vger.kernel.org, 
 David Lechner <dlechner@baylibre.com>, linux@analog.com, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490218; l=2354;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=5PGDXG8KfIwuebTr4Yw4hFqmMxYvF4DfyqlpoKDWaH0=;
 b=uahu4jE4DLgajDXFCmAE8gxxKTtDevkakL7BbhVjVAJig1zQ0xPPFPNNruuIcfpUbT30o9MOu
 N8h2/5JD8cxC5yrPWnKFzSjIEx2385kbTfkiDxLkxn0g5bslCVcaXX1
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

adxl345_get_samples() returns the 6-bit entries field of FIFO_STATUS.
adxl345_fifo_transfer() then reads that many samples of three axes into
fifo_buf. The data sheet says that up to 33 entries are available, 32 in
the FIFO and one at the output filter. Because of missing parentheses,
fifo_buf has 97 elements instead of 99. Reading 33 samples writes four
bytes past it. A count above 33 needs a chip or bus that returns a value
it should not.

Size fifo_buf for 33 samples and return -EIO for a larger count, as was
done for adxl313 [1].

[1] https://lore.kernel.org/all/20261123075122.373060-3-lee@kernel.org/

Fixes: cf04212d1fe7 ("iio: accel: adxl345: add FIFO with watermark events")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan. Not tested on hardware.

The entries field may only count the 32 entries stored in the FIFO. If
so, this is hardening only.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/accel/adxl345_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index bbefe3aa5ed4..dccb1b3745cd 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -203,7 +203,7 @@ struct adxl345_state {
 	u32 tap_latent_us;
 	u32 tap_window_us;
 
-	__le16 fifo_buf[ADXL345_DIRS * ADXL345_FIFO_SIZE + 1] __aligned(IIO_DMA_MINALIGN);
+	__le16 fifo_buf[ADXL345_DIRS * (ADXL345_FIFO_SIZE + 1)] __aligned(IIO_DMA_MINALIGN);
 };
 
 static const struct iio_event_spec adxl345_events[] = {
@@ -1599,7 +1599,12 @@ static int adxl345_get_samples(struct adxl345_state *st)
 	if (ret)
 		return ret;
 
-	return FIELD_GET(ADXL345_REG_FIFO_STATUS_MSK, regval);
+	/* 32 FIFO entries plus 1 entry at the output filter */
+	ret = FIELD_GET(ADXL345_REG_FIFO_STATUS_MSK, regval);
+	if (ret > ADXL345_FIFO_SIZE + 1)
+		return -EIO;
+
+	return ret;
 }
 
 /**

---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261206-adxl345-fifo-entries-ce6c531f3292

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


