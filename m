Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230645;
	b=G3xEqjegTwfDaEiZkwcEprGS1eYSigZbWccXHpGJRmcux1zeWO40uZBc6mA8MIYtAoHd
	 UIRNNejDfNLGeV5/ZF6y+T6ZEIiz8dtw1ZRO8keV+KWKNEvV+BJoHsd9dzliGwlbxF884
	 M5Ge5oE8YYZr+FaR5LCscnCkXqP5XsoEpPSyfXSmN5RlidCJo/rHnHn8YM+kUEQa1ZiWK
	 Rjk1aCs7JKNk5hvrWyDcmG9CUkzbI+J+6ouWD8/SLGULjwvylO7Eg9fAM6Lxl+dQF58d3
	 0ZPTvTl6vyJAwVXba9SMXFMLLzXmDX/t+1Vj5ZBp2xI9IsRAuB0kWiHE82Kw0x4NCqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230645;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n8t4ikFh28cSel2fo9Qr1lDeyf7UYYs0coAmgYgA4wE=;
	b=REuB45ydyNuQ26HAi245kuMj9wRx9Bc1w838tRb6UFt1vdCKVldXDKC+6InAfyKbYhXo
	 Zcsdx2VyVd/gcn5kNVW0V/mtUX/E7nTdaT01NXxRu1b5Pr26Q0cppKKglEldfj1Q8iXgz
	 RcvboEN1WBABzjs5qy+grmFRA3XNygRnl8tkPrVO5La1M6D9SDmy0qLTFeAWKfADyZoRV
	 vo24iF+J8ec28q5YwwgOS86jPLtYbsRC5f8+LG0vzvpxm4n9h8wjoFZuNQuqdnmeDDVcA
	 449guGN5Y/qgtvJeFERk2Yyi/hd5r1zkqB1DLn2XiXmLkUFeEPuh8N3U0jmv7YY3ELA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx2famsT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A110606A334
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx2famsT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230645;
	b=w0orMxZBCQvBpnLL2cke1sAvoRteypM7TK/CIZ940x7Is9n1/0ba+M+jCHy0OPWe+dKU
	 Y7ARe6ISoZxg8l3jkJKq7VSYwycORBtnsx4TJiSY2diSLxw4oJpUTDOvHQ3ySWo/P8TWZ
	 mhVG8/R5plnW2bXXaEVBySzA/RsE4fQhHEvl5aktDLUv4gwaEi/sH1LrfGeZ0mtDniS1A
	 UkVs3atwS8rNnzWvj4T0c3OFceuqmQSZQbPx1/afnwXY6qfMPcTyAUFdwQAcevkcUMGqJ
	 V/zXZ2BBZbO7eTVFzaicIWPZT6pva3FdflNQ2EvHU4/LBFUATAmI9z/wTRVTFslgkew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n8t4ikFh28cSel2fo9Qr1lDeyf7UYYs0coAmgYgA4wE=;
	b=mSmp0rE5TEivFxJdKVQUNMQdUOdVzzY61P2ZqYLFmTzxhJoeyt8iDq91UZAj0HmdtEOB
	 76plaqIcXdDbCRxEjHvF2qZrpe0W2DB1JFmyC2eHG/7r8r808xyVxn+WLXRPW2Gr0TIFJ
	 cFgGYVea02ryRRDh8I2Ir9qRxXdW1WT2ydnLJvyKvsdQcVjYv3xaKmXEgEVJhiR5U5efQ
	 3IIeVTU9mlmWNqfxBcwE3viKIfBPy2Rdg+Kh4njlgphkJvn/NzbW8XxUCuWEDml+M6cHB
	 48KHtFtSEVnoYoTb/1sVvHYHbTSfPRyClDBLCO9AKV9gcBehSXXg6w9QZzqqo2sc+Kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 186E81F01569;
	Mon, 14 Dec 2026 06:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230645;
	bh=n8t4ikFh28cSel2fo9Qr1lDeyf7UYYs0coAmgYgA4wE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hx2famsTYhU3u2K0306DhGL8wCIN0XfLpFYwwwNtONRth/OQIg9q8yfm0Uv7dIKLU
	 V+iIqXp5nkG5p4hbrajsAfnMX/YIaTvTbqNggE6iEmDtfCc2dljwHRoVjphsecGNee
	 v6BYE2u0km8WUdzaaHenfQdm8jexOKMS6FdNJbivtIzeTRgoBh2s/nPseyoZpfolqJ
	 wwVOeRJP9xSLG/OpBLNVX3A6cZu79VFGBXlKCaWO3HnYeemIApIxHft7yMoNGKe0nD
	 IGRTUzXUQpQn8P2GfQ44mdBeqHpVS5Ny/Tuji8ucQPmYJlOThVcnPDfYqm0RGJNMwz
	 gAG25WtJwzpDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F7D853A04;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:07 +0800
Subject: [PATCH 7/8] iio: gyro: adxrs290: check the HPF index in
 adxrs290_read_raw()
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
Message-Id: <20261214-iio-register-value-checks-v1-7-2b1df35ea10b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1361;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=CDwGZcUavEAC5BEDaRs7tmoU7zH/H2pIkX22GKk0Lt4=;
 b=zgE+fSyc5PpB6ign6RbI2JfX0rV7++Et6vNHxFo2ooopzE1xAJM62HWytJzbo8cGmNSRtLzCm
 AHA3PHXaOpKBFJ5+yGLOQSiRdega/sFgVRgUWADa8uxzzgAacx1u+jy
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

adxrs290_probe() caches the 4-bit HPF field of the FILTER register.
adxrs290_read_raw() uses it as an index into
adxrs290_hpf_3db_freq_hz_table[] without a check. The table has 11
rows, so codes 11 to 15 read past its end. The data sheet defines only
codes 0 to 10, and the driver selects no other code. So this needs a
chip or bus that returns a value it should not.

Check the index against the table size and return -ERANGE.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan and UBSan. Not tested on
hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/gyro/adxrs290.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/gyro/adxrs290.c b/drivers/iio/gyro/adxrs290.c
index 4e6977ece304..e1bba27760b5 100644
--- a/drivers/iio/gyro/adxrs290.c
+++ b/drivers/iio/gyro/adxrs290.c
@@ -333,6 +333,9 @@ static int adxrs290_read_raw(struct iio_dev *indio_dev,
 		switch (chan->type) {
 		case IIO_ANGL_VEL:
 			t = st->hpf_3db_freq_idx;
+			if (t >= ARRAY_SIZE(adxrs290_hpf_3db_freq_hz_table))
+				return -ERANGE;
+
 			*val = adxrs290_hpf_3db_freq_hz_table[t][0];
 			*val2 = adxrs290_hpf_3db_freq_hz_table[t][1];
 			return IIO_VAL_INT_PLUS_MICRO;

-- 
2.34.1


