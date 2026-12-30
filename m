Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661424;
	b=jbBI4N5ILFsGB+jFMyesLkjX0xNN5kcDKQoKw84MtSylZC+ll8tnV0SlVb5x+zyi1pY3
	 +iy+k0UL1/gZ34I1dMWGsPV431jM395DW5y2ow5903jt2JuRwGE8ilaHKTUa8NtaOzI8v
	 DU8jucEgRWXXtP062CRQRZyn7TulPNN7faKBtgb8GtgtEtA395fglTsCwGXhuJzJRz8BL
	 egEBk2zjtktmwePNdVfb8f2JtG/lhb5x4FietqcYhxxbsN01M9LlR+apBwrkkI0D4OzKE
	 hGIh4qe8zNlo3pt8Hn3yN/T5c4FRUIWEhEsajLo0Q5VmFjKaucCZzXpsU6oOFpF6p7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fUDvyDK1CxklzYib/qlfgsofQe+R0zPixE6EiE8O7Mg=;
	b=piJWsuZDDzci+dl+hb3DDmz/6pD51d0hoiz3crgVLE1PQpdeaV1rKqFOAm3VsU3XikvR
	 bH9CDD/Qx0PSNnt0+skYcUj+VvFBzuhHuCs6q9vKWXMJ0uRKdPnZnz8zDKGTj0TRKie2d
	 zwkudI3yMQZVVd80khCZrbIZDEfH2jrMVs0Le6Ue/x/HpEPxWhMofElvhHPSLGCqQJISO
	 WgXWWBdGCdV3SZWi15GYyfEqnEg94E7RHwynA9k7ICTeSfmJ5nZnlWpBXSPtgH43usQLe
	 +BFSBcn33BKAf0moxhNQtwYB8o524eyXeaQ4S/LFYOlKMDjoObOyi7t+zoHGeM9lMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNZaLRqd;
	arc=none smtp.remote-ip=74.125.225.74
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com [74.125.225.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E5F606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNZaLRqd
Received: by mail-wr2-f10.google.com with SMTP id ffacd0b85a97d-4f13d8d6e9bso2644067f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661422; x=1799266222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fUDvyDK1CxklzYib/qlfgsofQe+R0zPixE6EiE8O7Mg=;
        b=BNZaLRqdPp/j2vitPKm7+RK8Nt2pFFMgjNuSrt/fo+OPymr55wGmcvBbkWm+6/LNMV
         7vON1bfCFKfEKtZqrTVZ9UliR7NQOUpk+FmMQPqUYNVADOsCacdXcS4752TE3plN1be7
         tKa1BvqEPmuLJFYu9LUL7tIcZCmcEdZPfhCy26iyQlM4q+8uhMJaWEiVv7lIww1KaClb
         BOozZ1JocbuawYPnFjqZsuFH62mX3bMzTT5EiVOpRz6c32OaaMoOPOGP1wJZd1tQPi8X
         Q2KnorDARNQjGIZFPFsKYSyzg3+Eva58HuX+qgRF7d6aK3CrEGpyBLB8b00BOs3JmqX/
         kekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661422; x=1799266222;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUDvyDK1CxklzYib/qlfgsofQe+R0zPixE6EiE8O7Mg=;
        b=HIHecz5+u1/3q2T3shno65WAH3zqlLWDyoDzDMD+9JRPxXpBGEe9slBokbm/sSEVW3
         ZqqcYXPeOABirLlt9xFq+V30wDVwfTWJ3Oe8ngMnqO30a57/hRu/Ga8nbQKvE3eWN0Ix
         QsW8kMwTq0Cgh7KNfBSzB3mXTQqxjKS6R/UzLuTcrC0Q1bkiMlg+YbT5It5KtXkM6B2Y
         h8AzarccL0FRQBwAcIgzcrXEc9gysCJoJqjVF1vxb5IwpUDbKAEoz++q+wiGjzMuLaab
         H60DrPHhvtOBrtNk4oBuAIjDY9gu+qSGmwHDrwT5L4K65h3PlI4iOc+4Jo8s1fO51Xga
         /XiQ==
X-Forwarded-Encrypted: i=1; AL+hErGhOzDxgRYoo+0zKXtUK0prjIFpoI8nFeKGhKQ/xSWAZH0Lv/3mXznkfR+PNHLP3RR4E5HIKBZjycI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2/G/YrQUTyw6Y2Pxjv3wNRwy1d/zvBrHIyX+xcSECLSNU/k1V
	wutxCD9SzrGqzmQUDhNvhf5lDaTBxZKXtmHruL3eKaKacsYu7igVV1do
X-Gm-Gg: AZFdTZewORn+jeVLIGh5Rx0wvrV8tROw0g3Zrp+QGM64AtwhKL8fm1O7+e4gbt2F1EP
	WpPoYMbb3iXn2ZSUIYuTvICjMcHCSxsecrqXW2amAr/KkGuBDkYlPktrRAO47qKifq8qDPF+VIm
	wgqnZQ9qsBvsQ+CLXATzvyBfXZR2Z4fEIjEe8rJQBosFgzrmYrCJ2h+nPp4RjBxMX7cNX2fgDBB
	T41Sh/NrGf5Zp5wM6pA7onmZ7bTBLSrjoQf++wohxm8FswsqWQITsQW1P4kh5luGIzEPhW+jWd2
	MHr5pCjrLyOHdKYB10N79kW+ujR70LS/4v9bnjvkG/RSHNdHRU1PIYkG5zTdp4mJS92YtBjp1S1
	AjSZGT7NIx+wL2ULN1Gmy00/GQAB6RULQo6UoxRFVJ1hX6/FX3AnQUg4ikC8T+m/CohvHqYRhUA
	d/Ky0318vAatqGXJ7RPRgNLftnadA8K8RUTxhbS7h2oYrM/InpUOiDzRBboHYLggR4z74cYFG+8
	rZo432zFoAOFmQK12Ebdd40KVrTK1jpNbIr2KfwPpyeRFe51W8SZu2jXXJxbHNN34gBk24p61KV
	KY2qocxnyGLr7VxHS0a4gWfKrjCwxkQPmSZiS/GIugvDMRA=
X-Received: by 2002:a05:6000:2301:b0:4f1:4e90:4d24 with SMTP id ffacd0b85a97d-4f14e904db0mr30750529f8f.37.1798661422065;
        Wed, 30 Dec 2026 12:10:22 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:21 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 6/6] iio: imu: smi330: Report the scales in m/s^2 and rad/s
Date: Wed, 30 Dec 2026 23:10:11 +0300
Message-ID: <20261230201012.1070-7-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261230201012.1070-1-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IIO ABI defines the units after applying the scale as m/s^2 for
acceleration and radians per second for angular velocity. The driver
reports g and degrees per second instead, which is off by a factor of
9.8 and 57.3.

Convert the scales, which follow from 16384 LSB/g in the 2 g range and
262.144 LSB/dps in the 125 dps range, to the ABI units.

This changes the values user space reads from and writes to
in_accel_scale and in_anglvel_scale.

The problem was found, the fix written and the checks done with the
assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
claude-opus-5-6), operating as Claude Code under developer supervision
and review. The values were checked against the data sheet. Build tested
only, no hardware was available.

Fixes: 6f3d8de8886d ("iio: imu: smi330: Add driver")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
 drivers/iio/imu/smi330/smi330_core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/smi330/smi330_core.c b/drivers/iio/imu/smi330/smi330_core.c
index de9a0ea15..b48751c6a 100644
--- a/drivers/iio/imu/smi330/smi330_core.c
+++ b/drivers/iio/imu/smi330/smi330_core.c
@@ -248,19 +248,21 @@ static const unsigned long smi330_avail_scan_masks[] = {
 	0
 };
 
+/* range / 2^15, converted from g to m/s^2 */
 static const struct smi330_attributes smi330_accel_scale_attr = {
 	.reg_vals = (int[]){ SMI330_ACCEL_RANGE_2G, SMI330_ACCEL_RANGE_4G,
 			     SMI330_ACCEL_RANGE_8G, SMI330_ACCEL_RANGE_16G },
-	.vals = (int[]){ 0, 61035, 0, 122070, 0, 244140, 0, 488281 },
+	.vals = (int[]){ 0, 598550, 0, 1197101, 0, 2394202, 0, 4788403 },
 	.len = 8,
 	.type = IIO_VAL_INT_PLUS_NANO,
 	.mask = SMI330_CFG_RANGE_MASK
 };
 
+/* range / 2^15, converted from deg/s to rad/s */
 static const struct smi330_attributes smi330_gyro_scale_attr = {
 	.reg_vals = (int[]){ SMI330_GYRO_RANGE_125, SMI330_GYRO_RANGE_250,
 			     SMI330_GYRO_RANGE_500 },
-	.vals = (int[]){ 0, 3814697, 0, 7629395, 0, 15258789 },
+	.vals = (int[]){ 0, 66579, 0, 133158, 0, 266316 },
 	.len = 6,
 	.type = IIO_VAL_INT_PLUS_NANO,
 	.mask = SMI330_CFG_RANGE_MASK
-- 
2.43.0

