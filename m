Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349625;
	b=3eaHJOv8YUVzubK9T8OOYwKAF9dGL5hzHbPc2FWjluP3Ob6OvU0me06YYEUukI988PiA
	 ZQE2zIcqjet0YSbUhjuD3QfhBY+GHenXtQrmf7VesJoRDSkXVYINd24hj0+io5fE7LhKn
	 4gSvpLE7HZrtsXnidt3K2xBuwol9kjNF1h4s9wuRd1mYFVz/jvrxnOc02vySTooXpMJgH
	 p4ZVM3KGLAxYxe5ZAxLgQb/BzjZj5ZRiZMujbuRoi9Yp3lt6GzFO8Ida5uPbLwq4/VoJH
	 wOBBC+19lZauJ2CP6glVtsFezY2RVmAIlgzkBAx7/ODQatP4Hji18/q9GsMgL/iYnTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yJVV4s3M/z1fCNbY2+pQRnac7qqi0lYbfYfoormg0Go=;
	b=DSOYnoqoYD30T8N94mMynZPHw5mggPLCbrC02L6rSy/yQuwKY3HqUY1OU7YlnjPKqhC4
	 87KEWj8LWijK/phSj9bK6/6BMqw4Ktv7ewe0sGZpZWAn8yxVPJ4UzrjsH5b9l1+FxEAWK
	 xJHdd3gwea7ZsNa2KBDfCWItvHw3iLRKC1o9vy6C6NjttziE68FJyVc/m6x5DKkVtZMIX
	 keGFriMj8cZ9URJwGHRy3mPSGBmWCJgcxT2M4zdgAwBt22Yl7NJ9tNCbHPQfADNFaYwiM
	 6nVwcNKDgBhKm7bw72XpAvodd4V9OQ+n2r9oL9a/EwMabugeoOdqXmX3u4Sul9Dcsxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MpOY3X+j;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EE3606A337;
	Fri,  4 Dec 2026 02:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EE3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MpOY3X+j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yJ
	VV4s3M/z1fCNbY2+pQRnac7qqi0lYbfYfoormg0Go=; b=MpOY3X+jAG+0aDt1hX
	OlvV1mds+32pBH1deeR7c0HATH56Jyu5sv7Y7IV3luZvGbulcvHxFMlLNaKZLKBn
	dospDbB8CWbDuJIHaZgZj7IWOnwcOwPHWOepBO6e86jhHgB6YLAVVQveKB0N1/J1
	fd15adWWXRbXW8ToeVLUcjQ7A=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDn4SmaHhJrl6eQJw--.8321S2;
	Fri, 04 Dec 2026 09:59:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] iio: adc: ab8500-gpadc: depend on IIO=y
Date: Fri,  4 Dec 2026 09:59:53 +0800
Message-ID: <179634959304.74470.2476674549192687766@163.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDn4SmaHhJrl6eQJw--.8321S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr47Aw1kArW3Gw4xZFyUtrb_yoW8XrWfpF
	Z7K3s0kryDGFWFyr4xtFyrCay5Wws3J34Y9FWrJa48ursxZrWqyrnIgw17KFy8Ars3trnr
	X3y5Kw1q9FWjywUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZNVsUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RwO1msSHpyhmQAA3q

AB8500_GPADC selects a built-in platform driver, but can be enabled when
IIO=m. In that configuration the parent directory is entered for modules
and the selected ADC object is not built in.

Require a built-in IIO core, keeping the AB8500 and regulator
dependencies intact.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 07063bbfa98e ("iio: adc: New driver for the AB8500 GPADC")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Starting from the ARM u8500 defconfig, GPADC was selectable with IIO=m
before the change but not afterwards. IIO=y still allowed GPADC. This
was a Kconfig test using the kernel dummy cross tools; no target binary
was built.

 drivers/iio/adc/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a802d8ee4dd9cd7ddeea0d109b21a4bdd6435464..a0b7e27913d6fbbeeac18e7f7d9e65be5ddf3ce4 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -24,7 +24,7 @@ config 88PM886_GPADC
 
 config AB8500_GPADC
 	bool "ST-Ericsson AB8500 GPADC driver"
-	depends on AB8500_CORE && REGULATOR_AB8500
+	depends on IIO=y && AB8500_CORE && REGULATOR_AB8500
 	default y
 	help
 	  AB8500 Analog Baseband, mixed signal integrated circuit GPADC

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

