Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150780;
	b=jShafFoXnzUQ1aGoZTL/vEOLJLHesQZChO6INFj69Qmbas+lTIWdHT0ZI7wVVLAzITJm
	 9Q6oNH7pKGfZq7c5yDzpis0r28Ej60SkPB4DCvU60JHPJxSIONPzEouR2DuhZDrECR5rq
	 ejLyAJvTjjCz+GKdyWgMenDR0BtlXkob9IlXjIwZbnP5YbaIyUD0FHOsGZsvUIHl2EyqZ
	 OyM8KIG7oSf1wMeu/3jrHAeT59ARNPDFh5dwvYFhasE605QJcnzFSk9CSMpsFfqj/QLoi
	 YcbwXVbFWu+PgW8t2adTeE7+JoNoAM6GWeit/K8nebz69mQfEaWvjv3rQEUoABIQfDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mi2xH4lmc/jCQMSmKYTJzo5+99lFv1vz/uYWKyCdX68=;
	b=wA+9YU2bqHWZ8xIF42ppaU6z1nKStWrcgua4nTY+/R0npcu/oUrfZ8xQU7ImI4hT8FzE
	 WvrlO0Cbd3G4R+MUiAYSxK6CgpiHqWhDCw2LniAEY6mKprrFkyCw6tuIJ8R7zVRxQkoi+
	 hG/OCt21Ty3aw4lz1s5iY5dSBt3LCqnc38s1Y2Igmt4DZdwtTIiKcEOi2JnDb06CYDs3d
	 7QD044jvdnEx4grkXfoqrl8k2WscSshWZ8h0pvrLDIEqulbuHLyIdFU9ETrSrRSrfwXym
	 lILx9j28a+xen4TuBI29X7LgiwqI4EVszuo9HvERIhHseX4fdX5K7KRboZHc4ipGWWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkPcrx0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C80F606A330;
	Sun, 13 Dec 2026 08:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkPcrx0H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150780;
	b=g54Yz4sM7tv+dB0+MUSGgcPJ8sxxV8CJfbpk6QCpMbthvL+I/LoQgwT3Z/q7Xcb9AiFF
	 wenjbhvEkIZcVQTvI+KMSrtixYuhc57kZ99RtKodYPNTCf1zjMnPqSwmT0covfvitpbG5
	 FVIWfzrtleQXMaLWRAk5QO7wMBJZ9Ro/6rvwQfdhfPjLU62M+oV4VHbom95gpZePDrIqX
	 zdRHoFx0dig5zrU5lhDq0HNh4yhv9HhGswmB+KpnL/y7nDVbh2T2SeeEHtv4UcrtomNtC
	 jA/63IiJf0ekVR2+SGAIAcdOUYTalM44wslppVq5J/Mz+ldT34hDhtCJ3iKIgvGLvww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mi2xH4lmc/jCQMSmKYTJzo5+99lFv1vz/uYWKyCdX68=;
	b=Au3dNhi6AntTYzIPSESDCc/32qo4HMcDbYEqiy1YrmI2ZQ3XtLLjjT8a9sIAzcrefAmv
	 DxX3B9XN8YYT61nrfScxqdEnIeqK4f4DrSTNzAZ9IXsTBlJzw/CCkktg7kpgaL3WEJfqe
	 fQHo69/g32ZhztateHEw2z6X2MLOdXMUHy+M8vILd8NNszas5wsOOb/bZYRTUz++hiDZ6
	 JHZn7qVzH/iEws7y3VK2AI5huXKlSXW4AJortu1T5ae9dlcuYRdrM8NK7rXjTJDUyXMw1
	 TdvLJGAO8FNdtqR4hFFnJT7WwRsXTRl7FbC+aYfCh/GTmsh7OcOc5YNqy9DnQ/woKoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FD191F0156D;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150780;
	bh=Mi2xH4lmc/jCQMSmKYTJzo5+99lFv1vz/uYWKyCdX68=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SkPcrx0HJ+l56r7tZWL17BuvTIE32iCbXIhZ4tXTTX3exKVwv7UBWoJr5cXN3paw8
	 TtRHwViCqYu3eLqEV6QaspF4Clfg7pweQ6OGkJOIG6CZZOzOv5bxIZNG0L89vBiC2L
	 TVuO1TsYnFbPrtggKbkuHcxTSlFsphv+vPczEGJnmc8gp6tmOVcNZLk7lmKibbO9p/
	 AMykqcMybTXez8grxT9XFlFMP0OzvRSDgSReaXbAdtqVDCIZVaOpj0MBIj6HD/dvmR
	 s07Hk0hgIZOokS0+i2G1OTWZPab5FLbuejdoz+ZdUC6cuaM6pJDkw2bEc3v7p5ikc1
	 4dAs9nZf4i5Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18A3D53289;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:00 +0530
Subject: [PATCH 4/4] iio: adc: mt6359-auxadc: Disconnect the VIN pull-up on
 errors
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
Message-Id: <20261213-aries-auxadc-fixes-v1-4-36cddec191d3@yahoo.com>
References: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
In-Reply-To: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150777; l=1473;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=uc1r29oMJa7S6pvEygI9rD+cGD4RcE4td4eXWAnsLro=;
 b=/+c1XRev05YafpQC5snMS5nO2zh5IyLaZoJVLkuxD0GwfqPobCKZv4axN+sczsrMVf/DV4MZd
 06SJ8diNz2pDm+GE8jFytPZ9RKyyIxPd48C1NAwXUVQ/apt341L8owT
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

When a VIN conversion fails, the pull-up stays connected to the input,
loading what is connected to it. Disconnect it in all cases.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index ed78cde4d087..c83ca68d37b1 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -736,20 +736,19 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
 		adc_dev->timed_out = true;
 	}
 
-	/* If any sampling error occurred, the retrieved value is invalid */
-	if (ret)
-		return ret;
-
-	/* ...and deactivate the ADC GPIO if previously done */
+	/* Disconnect the pull-up even if the ADC did not complete. */
 	if (desc->ext_sel_idx >= 0) {
 		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
 
-		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
-					 MT6363_EXT_PURES_MASK, ext_sel);
-		if (ret)
-			return ret;
+		adc_stop_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
+						  MT6363_EXT_PURES_MASK, ext_sel);
+		if (adc_stop_err)
+			return ret ?: adc_stop_err;
 	}
 
+	if (ret)
+		return ret;
+
 	/* Everything went fine, give back the ADC reading */
 	*out = val & GENMASK(chan->scan_type.realbits - 1, 0);
 	return 0;

-- 
2.56.1


