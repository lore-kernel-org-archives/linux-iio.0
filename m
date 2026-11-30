Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997625;
	b=pht2mKsVQVWhdCfqK/FZoTY6lIC8UXlG4czRLLrTxR7/nnN9lSTjlFbspunKIIvEqxOT
	 PN2zV5Cb7EdoW9J77p4T02Wtyz/IKnyiepDCdXtUw7wcYzRdyNAngPXNURE9x1eZKLjgl
	 Q8lHMXcbN5yO3VA7hoZOOA8t95XzFYzGZ8c1EcwXOsuE822ETdmg2CfEBb6WOkOCmXpgv
	 lY2Qz/fhK9vPQWobc3bRHYVUFgMPgTJ9Moq4Xk+gGoeyqU6Vz48NpkHJxkbZ9k6mutkbc
	 3IJag7TW3Dfnsh8je0Q8RU7ykuJO7FX/WWlMz0EwntpCY5coqvjxawFxu/itS0CigSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997625;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PkhgQP2XaMRciRoXIdZqoznJLVL99ypEvAvrcdz5G+o=;
	b=ABFSL8NilIllvEBB/IMxdWgQngsyP4CnWpriQKzp7/ZIjy0uaeZ9Id65LMPf+Dy1NxCh
	 QcnvxPiHFEFEYlKFgwqOiWIA49ENN2pkRqzG2BQd8xFAUBgHJipbN3aKRcY6AamZv3bo4
	 L6g/wdv30UTROBAw01s2B+me/2ZD7LYPg3hitX9MeyiqF8Rap+lzY68iaiaKPegU8Pgof
	 UHb5Y6QoJmXg5p44lwO2l3DHaashWCkhBE5aumLjys4tK691GT9W/WuFtW/dgzXmasc21
	 sjm7QiNdvdrmYQXllRWlD6qucaf9iksVEKPL5hQkBP3sgWOiVWSTjFtqIrF/pHqDm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQwpd3qJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEA5606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQwpd3qJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4DCB1F00897;
	Mon, 30 Nov 2026 00:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997625;
	bh=PkhgQP2XaMRciRoXIdZqoznJLVL99ypEvAvrcdz5G+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fQwpd3qJGA61i48Fo94SYrqeQG8PBTPuVSozqHQmVXT9anG5HUBnfUgAa0y4YwRJp
	 SW8WOQmy+GipZwtcezijwvlzD0ZFh0FYeJKakGxpcbxRP1f5qhn7/FHvAyCPx5xXBN
	 63oE/wuFn/wUvuibXK28fRQUADddenI01jhQ5KhQRAlE3IrHLGXy3hJl/D3a6eTUWi
	 hr7J7iD7JONcNVZAsqzeDxIbmdq/KXRXz8dJXAzK07ANZg6LITZzPNFW+cdNDLK5ZF
	 OtKPd9mSUUwP+dj5hKHdUjPlVXOtZrZWQ0GUNmwQIuh3GdylVKZ2JTrF68KmYw9Ld+
	 E1I+HLI4v7BdA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:27 +0000
Subject: [PATCH 02/15] iio: adc: dln2-adc: use
 iio_trigger_set_default_immutable()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-messing-immutable3323-v1-2-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1235;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=Hg+4flceCBNZvREfpbhdopPCHJkDKTqPrOwtwEBl7Gs=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+vhq8hmy0ZDhygBo0qc4e9oXU6OruvKTr7E
 fyprwV8NFOJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/rxEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiKwJD/4ogiUwX2MENza2kj3QQxtC6pjjFESUOlTKNyf4VkgDgtJ
 94f5Us9l4Fb9xuxLsmWFDvOc0gcPF88PjteRcN6vemiQAdrAvgYzU/GctvatX1edYYiu3EUx0Xb
 Ot0ZlLU3TwOIr9zOdNBfHbgtLcngE1/5+seHbJzIKFC+t7hAFXX+8G0e1rC1ymPAkIq0ixs5owU
 WsNFDNZldfKECp6b5AGuZmmOpyhX6CWJV75r4KzJ9D3jp25w2LoCwx3WRF/y82BNmJI+U2gBkIs
 tcYe8X1VELvgQrwChalf5NnFcOkTn8Q0WBSirjuKTOor5FNvf7t688WE38MNE0/Sz+9BLEaAY8a
 0rrYEUbwtn8dW/nkENkU6i0WmYaYJYxRbTg9Zdo1fOiUOkRPmJlJzXpqSoEmW3KP4lYNU6OcBoP
 EvjbpLjy6kv4sAeVk4FH0a+to6l4KwZMOwIj4cBjwqj5QC/6goRYoB9o1EZPpxYMR6WYH8S9hg9
 iUg9DzXdlvRDqZZL/2jXqRtiliydktBmat11SwenLYX2/znAzrH/NR7WjBK+Xx8qeVN57zbi5bE
 5U/VF6qgK4MYAf3uYgeiroZ/uTJEZyEIyoeN42HcgGIeV96/XJeDlS/dT5C/rkwDeVPPQf+dm/B
 g46039qJCbFX5psX/cGhUNdIBXjIbRkLhevehlg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

iio_trigger_set_immutable() takes a reference to the trigger immediately.
As this happens before devm_iio_triggered_buffer_setup() sets
INDIO_BUFFER_TRIGGERED, a failure in that call or later in probe()
leaks the reference because the IIO core only drops it for devices with
triggered modes.

Use iio_trigger_set_default_immutable() so that the IIO core takes the
reference during iio_device_register(). Also check the return value,
which was previously ignored.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/dln2-adc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/dln2-adc.c b/drivers/iio/adc/dln2-adc.c
index b01c6f5a73b1..52490aa8ee7f 100644
--- a/drivers/iio/adc/dln2-adc.c
+++ b/drivers/iio/adc/dln2-adc.c
@@ -625,7 +625,9 @@ static int dln2_adc_probe(struct platform_device *pdev)
 		dev_err(dev, "failed to register trigger: %d\n", ret);
 		return ret;
 	}
-	iio_trigger_set_immutable(indio_dev, dln2->trig);
+	ret = iio_trigger_set_default_immutable(indio_dev, dln2->trig);
+	if (ret)
+		return ret;
 
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      dln2_adc_trigger_h,

-- 
2.56.1

