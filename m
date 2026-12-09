Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811565;
	b=eRDd0wQwdAbbVxYlk7+l+uhNdNQrULBpvYR6lRVq2kDd7gDYEtUMthTf4GM4ThSz3x33
	 E9fvqymmi2SNM7m7LQ3peqibL86l69zhQQ5qJzdKavOmaSFH/yYulwRMRvZwpBIyQt1+S
	 xroQMJ5wzRjU+NQOL4sNtfF4VD+0D52zNkzAbmMKd7qKtxsJdn+ow1mIgUCOWkp9lUD82
	 bgm3ujEaMQXmdFTJeslbM87IxguthmnglZPVXBI6eHtZPyjt+PB2rkeHB6ZPRFwjO6Vv2
	 sIO8WFq21Z+cc+/imksPMjKrg8e0O3VoSnMFv0Y4AOfTchFltx37T763N/YFXTX/RRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811565;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vb5I0hUEtfJvfGVgjbmE+mW+hdZO1QKoSogI61yrBNk=;
	b=GJI7vE2igNOOipNpJ4WQRoOeUerODacttDjPfH32Aogr2n3lA4M/Yt/rb9l1wl3s6EC+
	 R22xawF13fUodyaGMnsQKRFgEmTr9/S5b/aBFoPHO+xwnCo26iklMj4skF8jh8sj4O5Zj
	 UAcJrIbnk9IUbiNC0eV9fbGEydliCaa9SXjkxD5Zv7CfRxBES/80SHatP0EhGfas4XMY/
	 Z/JqWmI/iERhxjqsWcXw/0SIuzYC0gCpjMddQ8ATNYMZPlQlKuTVTOBYBgNRlWUp7XeL8
	 nmaoeGQB6D393SjZLvZ1La+mkPzWYg7ZlnnzVB/P5qXe+GC0lpYaRJTRFNWo1liNzsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJeGKMSl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BE7606A336
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJeGKMSl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796811565;
	b=1Pvgjip7iYV5RXnENHGUmySmuAjSr58yanPfLzLH206kycgxI4r3BjjmDKVg8rZh7cJw
	 aErYJBMQcycNxnHh6Mll4tqlssglw1nIwVTr3ujjN1muYJ2bBWkYuOGYjFq+Z7kGWxxOz
	 y1vdbUuVq9hUIL0qz9t29wwTkGzei9eaoCAGrYsT/L2HMplvqcAT5LT4WIl523FIqmfSh
	 BT1xOx0Rh2gKWh6bbseCwCem+l+GUDQgsCqJNhz9n5QDAywEfETU23DZzf/m4egxSG0CK
	 HZWCc1vQjCdQU0y7xe49KQCdlM5pp4+9bncq7bBvEzbfT4wM7n19sfhfbvh86v2KQeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796811565;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vb5I0hUEtfJvfGVgjbmE+mW+hdZO1QKoSogI61yrBNk=;
	b=QqmkRbSayYJ1CKsZWte+D3IWkbjo5QvYuha+J9N356SZDC9Sp7sXtiDqaxREYZonP3+j
	 ZuvkW0zVJrWMM1iRomuV6aJuJ+27nLVYPWIb1axKKK/viETchWLb5nnicjDhVRo8GsDKf
	 TajeG/AT7NqVG3xaalvfkONZSFqyuLaBGMIpgFlZszOTkGQCi+jV3vlRYf8d/OoJaBb8o
	 yma8/rPnXOiWjNVDSwt8ZJViTLCcguouXJkchx6NnnKEL34PRJnkKrv7XIkuy9oekATEp
	 xpExeEqrQ4lWzVm7Xq6oMpxgi0MgdHCZDUO8kuhQMCa9x4Q9n9jBx7sadPrfkqI5m5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E11091F00A07;
	Wed,  9 Dec 2026 10:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811565;
	bh=Vb5I0hUEtfJvfGVgjbmE+mW+hdZO1QKoSogI61yrBNk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QJeGKMSl6zIrEdeQW3gc7D7s9YM/d1jVuLwXWMQYC0niTLloHnJNkVVSBJjWc/JyN
	 69oDAzy0Uh2VQ2R+jcjItEICK/wB+gj2+ijkhW0xuxiAms5A9KSgBZ+yNEKjP3tZG6
	 I+dz71KRLfZ4fti7sfN0BXmbJQ/MR3X9zhHH6myRXGai5Pdv4wYfROLh6twhJ716wI
	 KStOGkvigIOoNZ7FI6HdqQhaJuBVGM1+F7nM9cW9SLB/tEPbEuyWkiIwwWtD1MCjgl
	 oljrmgHxvoC6VljTV3oB9K60jsUY12oJxt2mfbuB2sKe9DcQC4I3n6rj+HnsTl0FNg
	 x/h5ZwGOfO8fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67F3751844;
	Wed,  9 Dec 2026 10:19:24 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Wed, 09 Dec 2026 18:19:07 +0800
Subject: [PATCH v2 2/2] iio: accel: stk8ba50: use a local device pointer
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
Message-Id: <20261209-stk8ba50-mm-v2-2-15588f022d0b@hexin.host>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
In-Reply-To: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796811562; l=3137;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=rml8hxSBpvzyzPsv9HkeTBAy6Y2IWtVXH3EVk2HBJpM=;
 b=JLwIr+A7sPJ7gFUK24FmitQi9EQuPLrWob2JvB0/w1iqrJ9hopupOyBXrOQ4QVPbys0PyPhBJ
 QS+aOnulExDCjAfY70mbC2Awbc8xovToxwnMX3tTnpC5Y382KZZSDGI
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The probe function spells out &client->dev in every dev_err() and devm_*
call.  Use the local pointer the mount matrix read already needs, which
also brings those lines well inside 80 columns.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/stk8ba50.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 69bbcc0478..0d817c760c 100644
--- a/drivers/iio/accel/stk8ba50.c
+++ b/drivers/iio/accel/stk8ba50.c
@@ -407,7 +407,7 @@ static int stk8ba50_probe(struct i2c_client *client)
 	struct iio_dev *indio_dev;
 	struct stk8ba50_data *data;
 
-	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
 
@@ -433,7 +433,7 @@ static int stk8ba50_probe(struct i2c_client *client)
 	ret = i2c_smbus_write_byte_data(client,
 			STK8BA50_REG_SWRST, STK8BA50_RESET_CMD);
 	if (ret < 0) {
-		dev_err(&client->dev, "failed to reset sensor\n");
+		dev_err(dev, "failed to reset sensor\n");
 		goto err_power_off;
 	}
 
@@ -447,25 +447,25 @@ static int stk8ba50_probe(struct i2c_client *client)
 	ret = i2c_smbus_write_byte_data(client,
 			STK8BA50_REG_INTEN2, STK8BA50_DREADY_INT_MASK);
 	if (ret < 0) {
-		dev_err(&client->dev, "failed to set up interrupts\n");
+		dev_err(dev, "failed to set up interrupts\n");
 		goto err_power_off;
 	}
 	ret = i2c_smbus_write_byte_data(client,
 			STK8BA50_REG_INTMAP2, STK8BA50_DREADY_INT_MAP);
 	if (ret < 0) {
-		dev_err(&client->dev, "failed to set up interrupts\n");
+		dev_err(dev, "failed to set up interrupts\n");
 		goto err_power_off;
 	}
 
 	if (client->irq > 0) {
-		ret = devm_request_irq(&client->dev, client->irq,
+		ret = devm_request_irq(dev, client->irq,
 				       stk8ba50_data_rdy_trig_poll,
 				       IRQF_TRIGGER_RISING | IRQF_NO_THREAD,
 				       "stk8ba50_event", indio_dev);
 		if (ret)
 			goto err_power_off;
 
-		data->dready_trig = devm_iio_trigger_alloc(&client->dev,
+		data->dready_trig = devm_iio_trigger_alloc(dev,
 							   "%s-dev%d",
 							   indio_dev->name,
 							   iio_device_id(indio_dev));
@@ -478,7 +478,7 @@ static int stk8ba50_probe(struct i2c_client *client)
 		iio_trigger_set_drvdata(data->dready_trig, indio_dev);
 		ret = iio_trigger_register(data->dready_trig);
 		if (ret) {
-			dev_err(&client->dev, "iio trigger register failed\n");
+			dev_err(dev, "iio trigger register failed\n");
 			goto err_power_off;
 		}
 	}
@@ -488,13 +488,13 @@ static int stk8ba50_probe(struct i2c_client *client)
 					 stk8ba50_trigger_handler,
 					 &stk8ba50_buffer_setup_ops);
 	if (ret < 0) {
-		dev_err(&client->dev, "iio triggered buffer setup failed\n");
+		dev_err(dev, "iio triggered buffer setup failed\n");
 		goto err_trigger_unregister;
 	}
 
 	ret = iio_device_register(indio_dev);
 	if (ret < 0) {
-		dev_err(&client->dev, "device_register failed\n");
+		dev_err(dev, "device_register failed\n");
 		goto err_buffer_cleanup;
 	}
 

-- 
2.53.0


