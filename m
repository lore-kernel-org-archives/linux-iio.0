Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678150;
	b=ynrF9h4t0vAi2tOyp/UAD2GCMaXLzbMr1K9Xnn54Ogp4p+1N1XlGTcmD3Vut8VijGXCA
	 8BeZb/9uzYOI7WjTpppD2ZvY3+cMRadV6re1Az3C3uiSdmt4hjOUWZyehqV47CD6JtTpA
	 Lx0EoSLDCfXf8ulTGoTUCiBnj5UAeIPDnVWInmjd4536bLtzYwJtwG1XlzMUDudO6uccr
	 wRpdI22fAgTviqI0UlHbBf4/LFJUqjZdgpZAtrdC8yhUMcOTY85wSPAqj9XJQtmndaLkh
	 5qvU8KSPVwPhE9/DQr7ymD7JmRxkjbDwLDNjK6mWG96rmffRms7vS9295HEm+HS5oPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CLP1OgTH/eQR5g4AUWb33uTpD5QC6QxIEFh/GjNOA1c=;
	b=udKgBDH1UsMaiVnSoqJzKFMyZI5JBVOlJZHPXyVXx4D18yqakD7LJMwBEsYE2o/Owrk9
	 lhA7ulyutIjgZLdVFK+d+GeT+mfkWsSnDC/zrtllwnx1sY5FBoyLugEQNb+jH70oNwbkY
	 ig2eCk00xAK74UxQYCoOZZ3UUThE/iSOXgtCfbkJP4EKHts+PixrGIxNgCU1iGIaoAxkS
	 M1x4XwFfp7Nmf3KGNCS0fYOtaYGUi7VYntEWQtoLTAOeHtBjDsOyTHr6D+LBZRO5sku9+
	 g9Q+W9hzix0MboZyI/KiWVKgHlxZDvRJLLjpUctLlj9aGbKLDgLInhi50vq26oacUyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lw90BoJs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE8A606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 21:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lw90BoJs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796678150;
	b=iX69ku6WHFp8rg5ZpgfW+GXdokH4aWD76QRaZVk+omtjXWP84fZvW6CczseYjuODsnHR
	 W7vGjALlJocD/ynjfwyPZD8ItJmPxB7Vxnexjn5igbaDEDOJvnYjpob/yV2VlB9mq4HTq
	 CWT0g7B4dxkCn04/ozIZ+7/HcNERWo78lpv41v2rUx7aaUMTGdnvrnMbq6DakZBWtIoW2
	 WQO3P0eFUrp4tnL3wymk0Y+YtFpqgxzadezkOzcE7GqDHH2eUF3jU21Q2Duv4/251OqNY
	 vLn+4Z/XBkdqZ9njzkv1sl4u6AH4bWzP8oWq1GebABE+qChFikVx+8W/yx1YjqXIeuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796678150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CLP1OgTH/eQR5g4AUWb33uTpD5QC6QxIEFh/GjNOA1c=;
	b=FBwhk90rH+f4NIZMUrGKPm543S5O5PGGoggC4qrLAdVy6JRLxa5xQ+tBeV8JKOk9FdmH
	 WD9RWk1bQeQerPQ/J8mAy5F519cJlYJTVmzp9FYAdC4S0GQSkPuIGyhnebewlYjIXqGKJ
	 5xe7rPuVCzmnjma0SFLxxKCTppsylQfjK/jhqJX31cWBxPmR+SfJqt1RpzfO+/jfz+oLT
	 HWKUvWvrcfLFdWWjnhaEC4A1IzROdKGyieqhFMFIIwWm/v5JilLyoIiWBrTcs9D1P2+iA
	 QJwJNJs0VuHpsZiNm7ytHszvVPm5Pq/vVSnvpjwR/gmY5bGGKH1HOZOLmNtvNBNY0JA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E972E1F0093B;
	Mon,  7 Dec 2026 21:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678150;
	bh=CLP1OgTH/eQR5g4AUWb33uTpD5QC6QxIEFh/GjNOA1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lw90BoJshubuB9OfoMqLcIC7kzXd5q3ijMKXBCbGXSFhIE3B/Qp7uoygjYpb+GtRJ
	 E7t6BewsjVHU0Toz2+PzhEmMAHF0XaZeujncQMdk5DRPiNtl+iCLcoVthKI1xMZKDC
	 j5lAJg7DCIkf5NaKF1VLAfU498WIhCLCyXaJ6oc2vtMU2b27ZnEVLWjwQl5hGHChAH
	 09KWXfI9nELtCBdoD0Y7kq9MZd5CnMEEEzzVssJsh982s7usD9M8rie+J7DyxfXTTa
	 UZb82vxKs8kI+0FD/N/OI0TXerUN7yoqXejO1tfu8eYYbxOvQW8pgNKLp4wbKf8Rx0
	 xHVIFEEhJEr7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76BAF50F0F;
	Mon,  7 Dec 2026 21:15:49 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 07 Dec 2026 15:15:49 -0600
Subject: [PATCH v2 1/2] iio: pressure: hp206c: Drop the unofficial ACPI ID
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
Message-Id: <20261207-kbug-l2432-v2-1-bc28f39879f9@illinois.edu>
References: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
In-Reply-To: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
 Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796678148; l=1331;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=bjAGgHX2MS7bFfn9uzxP5Qm82taoH00HXtIcXz7l/PI=;
 b=DOnag/UsYV+sEyd+bYJT9sPG5rthbqgAu3Y8WC4C463f7jEBVZFli3dsbfzFvaqUFCCNyo0Yq
 IkYtgnPDKBDBtGe8cb1y41+nnr4ngvwiwtZDhJjbaim8khCu+hIE3hG
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

The driver matches the ACPI ID HOP206C, added together with the driver.
"HOP" is not a registered ACPI or PNP vendor ID, and no device with this
ID is known.

Binding through it would also oops: probe takes the IIO device name
from the I2C id table entry, and an ACPI-enumerated client matches no
entry, so i2c_client_get_device_id() returns NULL.

Drop the ACPI ID. The device can still be instantiated by its I2C name.

Found by a static analysis tool.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/iio/pressure/hp206c.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/iio/pressure/hp206c.c b/drivers/iio/pressure/hp206c.c
index 29797dd9af85..e8e4ccaef859 100644
--- a/drivers/iio/pressure/hp206c.c
+++ b/drivers/iio/pressure/hp206c.c
@@ -399,18 +399,11 @@ static const struct i2c_device_id hp206c_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, hp206c_id);
 
-static const struct acpi_device_id hp206c_acpi_match[] = {
-	{ .id = "HOP206C" },
-	{ }
-};
-MODULE_DEVICE_TABLE(acpi, hp206c_acpi_match);
-
 static struct i2c_driver hp206c_driver = {
 	.probe = hp206c_probe,
 	.id_table = hp206c_id,
 	.driver = {
 		.name = "hp206c",
-		.acpi_match_table = hp206c_acpi_match,
 	},
 };
 

-- 
2.54.0


