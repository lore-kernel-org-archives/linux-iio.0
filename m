Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230643;
	b=dSPOFCwMmmujrSKE4jzMIcHCtsPsJuJ7GWbkgoLhhLfN7bGg0cdTfx5FGXHKxW0eCUIj
	 x6w7jw7BeKQ6Uqd2P2ugyyiA4tgYKJ3sSYywD8R/424gFdXDuhAdolfLt8gkENIHBCFqA
	 2U40ZtZ1hIAVskJWcJpNKVaV/64z8hOgzbZaPfxct3ZboI1RDg8JRcBQjpZrz+MfUJk5p
	 dVmdAHxWktEJtHiYJ7bQq2AqpC1OZ3vHGztOxGRV9DsPXqELCLO1qbDqDug56iezSVhlQ
	 NArWHsMBp+a9QCqzf/pTFfZ/if01QaNhnOvk/xBnjvhgIiDWE8gaC7tZPqdBaQ0RMjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230643;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xh3JO2vVgtYI7Nb1Mm85NKElOBALqW7sYQQ3LRSoq4I=;
	b=nXqDOP+e7S3VTAo19YFOiVCi3Cs146PtnGnmZIt1Szitrum7tkPG3fzCKqJ4D0hBhy/f
	 Ycb6FWjzDaWsGDxnFsmqj/aDOXtfRdnsZrkYTKHOp5IL7gLtNvKli8r9AUg5EHU7Mu5QB
	 PTvXGSh3WxdDdcnck7T/ki8fI7cgpOVyFkuMoIKqoJvcNR6vF1Et9RtRz1s8v1Tf3/+Mu
	 mw7PEQZ1MrAqiOEygrSak18MLgJb91DN3hLBPHNDmnzaI6SLXoDFoqUK/R4UFzkTEuXhT
	 5jJ/TpEjxGV0E8eXIlD5FRvioSgV0auMhTPo+D3/0omg0XLnYIrdi1VgkV65wDl9RdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okLCfRRD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987D4606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okLCfRRD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230643;
	b=wKVQyENfUJ6eGflsHkZNElxufdCe+rRk4BRh8yPNdnTSnMXefK9avNM4AnwyZ4Ie2PoA
	 CwiEq4UEtS7iLtFSe5VVUZE+CIkC0cntw2WHsLtBmrdLt5KCu3ORcNyGZCN0AwH7uqjrB
	 O2s4vTNZhPVAp/GHRA+Qk5XUpEILkQ6SYuLUoY6NYCExE+sJGTPMPXl1/PJGyl+9Cg6fj
	 Pi5BOpDqW04YBQVWxV4Kr4r3piKiEGSWARslMr+umrf3hLB90hit0p4B5/Khd/ix0MZTY
	 5n9l3MKI3JFVgY6ZJz5M6FHOMLEzbagXblCMBYhTvoybL43uAiqvef8MspgEupKTGqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xh3JO2vVgtYI7Nb1Mm85NKElOBALqW7sYQQ3LRSoq4I=;
	b=d9WpySAD4YRl24xOfibpUOGy57KaU0UE7gBpfd9BsDegDUv8nfdWCAQ6E9qKUjrocKrC
	 xxqGoAq8BpHDpxnOwFistohSVxqvFxngpbVaIYcE5XMfxt/9yua6YMdRTEOQnoB2mz6k5
	 KN9Q6KkdaHVdEM3NnKbOnaDaPHQ6OnQPI2q1JSdMMHJNAOObBPAjidibFEIrHvjwvz1EG
	 1KAhlL9WhYJuyij2wzPtIO3DZ8g1bwDjI/RIS9RT26y/iO0w2b9vPOcYMEwol/qABnsTJ
	 UkFsKyd5TBJinI281rSrs6twfzwEXQrSc5/925ZwVqielmJOCM/zAcSPEygSAVtAgyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1E891F01564;
	Mon, 14 Dec 2026 06:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230643;
	bh=xh3JO2vVgtYI7Nb1Mm85NKElOBALqW7sYQQ3LRSoq4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=okLCfRRDq+G496TkI3AXkwo/ArPE1n/Jtc4dV5E9Tg99dNhKapHWUYIc21nZW9Vdi
	 wxsyWiCvc+8m0nSRl9tsXxB4DaLgn6nE8lNNklAj+Xtsp+hBKeZZA1W0ed/6pgQYNG
	 9R1uH88IgfxDLqlS6BuSvOyyABJ9d3aZSHCdTZmO9sciZVttqLb6buPPuzBOETYgzM
	 JkgWMVKzqqGzZuQfoaXUnbOWiexWW3kxC0dtF1XGpRqHIJAHwfPq2WczBbyms7XiHC
	 KsnzI7nE89N5aZyzHxQtbBMe10qt3vZUN0sU1G1Ak0Ofd1XXbdCyIjJ2RGHqIx1a6H
	 7AC5zPLH2IhTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62D91539F0;
	Mon, 14 Dec 2026 06:44:02 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:01 +0800
Subject: [PATCH 1/8] iio: imu: bmi323: check the sensor type in
 bmi323_read_raw()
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
Message-Id: <20261214-iio-register-value-checks-v1-1-2b1df35ea10b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=2514;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=GftMd7e7ulSh1PKAJEVGNcufe7bj0vttZO2nBKHnXvU=;
 b=J0V0KxbkGraMtQM+XjDJHfYCG35vBSRmsi77OVaaA/xQl1DoPs8mWed4UFoVANXiSjh8SV/K6
 Ob5MrAZqriBCxvPUs3B1i0FDw1MaTR+tuZXm++LmV1K6t8APBFMsb+Q
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

bmi323_iio_to_sensor() returns -EINVAL for a channel type other than
IIO_ACCEL and IIO_ANGL_VEL. In the IIO_CHAN_INFO_SCALE case,
bmi323_read_raw() passes the result to bmi323_get_scale() without a
check, and bmi323_get_scale() uses it as an index into bmi323_hw[]. The
call sits under the IIO_ACCEL and IIO_ANGL_VEL cases of a switch on
chan->type, so the index is valid at run time.

Clang still compiles a path for the -EINVAL index. Since the commit
below added a check of scale_table_len, clang ends that path at the
out-of-bounds read of scale_table_len, and objtool reports an
unexpected end of section.

Check the result before use and return the error.

Fixes: 2eacc75d7040 ("iio: imu: bmi323: check the config fields used as table indices")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212053950.k0iqQdgu-lkp@intel.com/
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Reproduced with the robot's config and clang 18.1.8 for LoongArch. The
warning is gone with this patch. Not tested on hardware.

Denis Rastyogin's patch [1] checks the result of the same helper in
bmi323_read_avail(), bmi323_write_raw() and two other cases of
bmi323_read_raw(). This patch adds the check in the scale case, where
the warning comes from.

[1] https://lore.kernel.org/linux-iio/20260504111946.28315-1-gerben@altlinux.org/

I used an LLM to help with the reproduction and this patch.
---
 drivers/iio/imu/bmi323/bmi323_core.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/imu/bmi323/bmi323_core.c b/drivers/iio/imu/bmi323/bmi323_core.c
index 17f1d7e354aa..ad198da1874e 100644
--- a/drivers/iio/imu/bmi323/bmi323_core.c
+++ b/drivers/iio/imu/bmi323/bmi323_core.c
@@ -1757,6 +1757,7 @@ static int bmi323_read_raw(struct iio_dev *indio_dev,
 			   int *val2, long mask)
 {
 	struct bmi323_data *data = iio_priv(indio_dev);
+	int sensor;
 	int ret;
 
 	switch (mask) {
@@ -1783,10 +1784,12 @@ static int bmi323_read_raw(struct iio_dev *indio_dev,
 		switch (chan->type) {
 		case IIO_ACCEL:
 		case IIO_ANGL_VEL:
+			sensor = bmi323_iio_to_sensor(chan->type);
+			if (sensor < 0)
+				return sensor;
+
 			*val = 0;
-			return bmi323_get_scale(data,
-						bmi323_iio_to_sensor(chan->type),
-						val2);
+			return bmi323_get_scale(data, sensor, val2);
 		case IIO_TEMP:
 			*val = BMI323_TEMP_SCALE / MEGA;
 			*val2 = BMI323_TEMP_SCALE % MEGA;

-- 
2.34.1


