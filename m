Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635568;
	b=1ATbb/CSYxI/IVSfud1t95Ym6L6v/b3KgDPWjLc+wvBM2uQ9BT8rYqRxt+jgC5vMdbRq
	 3xB6O952x8bSX+XZIGd1Yv98yzTiscvxReb5xQKL77muqXD9izeodZYRkE5dMth/8k6xE
	 WaRvlVLU57N4CK46z4ntMba0tThdA57KYVx6qiRmFhTj0FNvzjE5zJiwJNtHRMMFJsn5z
	 Yo6G+xHwnhUO7+hkxMAOOp+ltP3FkIIhrIztuZgnAhQGZTUR5T7POFivcV+UWduuBwfKp
	 FRtecEdgagVT8Kt0AGdJQypk7QJCx1UNjVktLrV5myQnSsdvrkUsvthQLH0f6G1JjOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635568;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9f0wxXeI8XiY6yBD16SKq5Dhk5CRIrsA9DKKyJSiU0o=;
	b=jpt0ISlPPvAdxZS6RA7nRz3naWRv8Vf/IolVu4vRp1GsUtn7K4utC8AFTvagr38bguSK
	 7TqNRi5N/v7rqbMcE56Cda33N1dV5yxXTZTJqtIbN45srITxRjSvK/66Wi9gPYNS8JR2x
	 UP3nzKfseYCIDHc9Sbe09Vq/5Hz5am9p7CpHq7Mm+64EcOnfOkKTQe4qrBX2BhYqMYUhk
	 LbVdxCexoCV4jCim91lIgNd0ITShb2qMtmTGlQnVu9ZDjNZXxjJBtGjfIMUCY6h8MPgPh
	 ZUMyzInxHsutimwWkAjjCPqGKQ4EOzg7mjyVUqt6kF2rwOo8K3MMa52dD06K/K9Na3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1109Kz3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45619606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1109Kz3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635567;
	b=GYgpZM8B7nKYKMMhISo9kTjpP0WZiB5Fd5ULxgsBAY+oU4HzeqBdfGoUyKZysbOAbNwm
	 NS+xgV6hljktWIzrK0OICCNfhlkbsObIbDDKcjZu6ftvoD3I+/AysmZ9kJBQQouwnIUCH
	 PADufACAXMR0s6UjHSRqGHhxoQF4PntM3RVPaGf/wlr+viNixKbJQ8Mn51vUkeFhiLMm9
	 7YKwihkVqDz/AXpgWGGTcRInnSwveWQADeUdHlrghgQsGNsP/syzspY8A88Or9caBAwy+
	 yKSZ1ePIJ0ONHmO8YwAE8cw/e0yXnDFG8V2HCsmF7VYOQOUErnr8L5+f2yWjDzhCX1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635567;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9f0wxXeI8XiY6yBD16SKq5Dhk5CRIrsA9DKKyJSiU0o=;
	b=fctAHAurMe0lzgHtfas1mO+tgF9Y0A9lkQUOEWgWZTeZdPCGPkTb/76qfJBOYxgytaz/
	 yR50rG7hQCzvaSKNAOZJ1nZ5lGdqjzPMMVyRnZYWQ52LLrzAZhZ2eQZN5FxzDkXqFmLya
	 7EFK7/z6NCiP0gsshHE4gmSym0icohgGE7b3auPo4Ag2uoB+ZxBaMtLB5yM0h/cJNJsM9
	 Drry9nKZH2o2OeQK25NitGAc4/AeebwyhdO0Owrp6WGoSZKB7JFOqTGtzfCky3otGApEx
	 V5uZq8X/CNrqiCD3vHyNhZwkZBQ1NURyrR+xsjjAhAkddXHdgBeZsczqSWA20kDt12A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 698761F00936;
	Mon,  7 Dec 2026 09:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635567;
	bh=9f0wxXeI8XiY6yBD16SKq5Dhk5CRIrsA9DKKyJSiU0o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=G1109Kz37rL1oIewNbp/ucZof+G+eXFtO60iPelVB8yrH4zXFOi7LSZJ5qGSlVpfy
	 Es81ER3BWlqYrjs0cSyo2Fy4w2MOvg7yKhDQ5tdMCGE4LNo4jF7h7mvHlEFQ/2to1E
	 0TMaIzz5T7cBtLwLWC0bJMU5gGUb7XKDoxVZcTnSn05mCbIvdpoazenwlBr5YEgS1U
	 9EmEZuYOXNrfX3VB0G9F2kXE54XMozqSGajDHm88uXyefwJ9d7D72Vxh6G3hlWyyf8
	 XnLeBZxD5VCDvrMVsP1D1J9les1qG0I3c9mZKSIzEkz1MOKMc7ffgjOkPX2aKKft/f
	 y47Z/7eMju+rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF0D750BDA;
	Mon,  7 Dec 2026 09:26:06 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:26:07 +0800
Subject: [PATCH] iio: magnetometer: hmc5843: mask the rate code in
 hmc5843_read_raw()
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
Message-Id: <20261207-hmc5843-rate-mask-v1-1-2ec8385f3b78@gmail.com>
X-B4-Tracking: v=1; b=H4sIAK57FmsC/2WMQQ7CIBBFr9LM2kmAFku8inHB4ChoioapxqTp3
 Qu6dPl+3n8LCJfEAodugcLvJOmRK+hdByH6fGVM58pglNlro0aMU7Bu6LH4mXHyckfVW7aaRyL
 noP6ehS/p820eTz+WF904zC3UDPLCSMXnENv0n2wCrOsGkgHdmJ4AAAA=
X-Change-ID: 20261207-hmc5843-rate-mask-035e51e7bb88
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org, 
 Maoyi Xie <maoyixie.tju@gmail.com>, 
 Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635566; l=2226;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=xzbFLqGyjADAQMBlJO6DcobwzN16qKSJR7Rh5QinDTo=;
 b=2MnlVp9nS1EdxjsPxFQNgsMkdcUQVVNfgu6CJa9/CCJuM0ZE3jOQjwRBa93JnWv0aXRbIrWkv
 mx8roxWokUfD3OxsRtG5BbXXtoDjqXpB9KdorAwED7a1k4OFxPfjOb5
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

hmc5843_read_raw() indexes regval_to_samp_freq[] with
HMC5843_CONFIG_REG_A >> HMC5843_RATE_OFFSET. Bits 7:5 of the register
are not masked off.

The HMC5883L and HMC5983 datasheets define bits 6:5 as the number of
averaged samples. Their initialization examples write 0x70, which
selects 8 averaged samples. On HMC5983 bit 7 enables the temperature
sensor. The driver does not reset the chip and only updates bits 4:0. If
any of bits 7:5 is set at probe, every read of
in_magn_sampling_frequency indexes past the end of the table (7 rows, or
8 for HMC5983).

Apply HMC5843_RATE_MASK as hmc5843_set_samp_freq() does. The variants
with 7 rows do not use rate code 7, so also check the result against the
table size and return -ERANGE.

Fixes: f326a5250611 ("staging:iio:hmc5843: Added regmap support")
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan. Not tested on hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/magnetometer/hmc5843_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
index fc16ebd314f7..449f53eeb242 100644
--- a/drivers/iio/magnetometer/hmc5843_core.c
+++ b/drivers/iio/magnetometer/hmc5843_core.c
@@ -384,7 +384,9 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
 		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_A, &rval);
 		if (ret < 0)
 			return ret;
-		rval >>= HMC5843_RATE_OFFSET;
+		rval = (rval & HMC5843_RATE_MASK) >> HMC5843_RATE_OFFSET;
+		if (rval >= data->variant->n_regval_to_samp_freq)
+			return -ERANGE;
 		*val = data->variant->regval_to_samp_freq[rval][0];
 		*val2 = data->variant->regval_to_samp_freq[rval][1];
 		return IIO_VAL_INT_PLUS_MICRO;

---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261207-hmc5843-rate-mask-035e51e7bb88

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


