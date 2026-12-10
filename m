Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906563;
	b=QMfiMw1WbRXJ7y/jnr8wjWXJ64fqzyJVM/5AlQmfjG/pmvAjZ0t2dz5OmdoJdfdkh5pk
	 8e47hscns6jrzI/kxDcs4GmWqOqpbotz0QpafJbopeTpQ5QqhD+GrVp0xT3gE2G3uCwL9
	 muKn4lbQGy4zlPDiv2f5b37BkLMynSGkmjvUpUxrg4qdeuljCHh9LaV51OvKe4/d9xKSr
	 7MYwhLTzOsYjViBcD50sFGEXeYADjFFPQdjQzY81LtX5irbOayP791oa28IMnhOmfpmyR
	 5GELx+HZlurQMyxeGzXt3ITYLWC9PNDc8QG7Wim4IlrfCbLfPW7sznAhBY4nrscTb4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906563;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6NFpZ+e60qb55ucfoEnixoz4NC6c8ieQtxHEp8Y+6pY=;
	b=ohZWsh9RxHyabHQ0M86goRrqbzby31E/MNn4E5hYe+CGRxZ5CWbVpxVGvVx9r/d7GEf8
	 k5omNIxxw9FfCH5T4jrljWsyxJu+rJA48ec1cGqSrxf67OqLeBk9+3PQNYJ7LvWpWTyG9
	 xsEBbDbnZX7mAKbdygcIwY7O/bAX5C1kgEDsh/wO+jtKZm4sWQSuKgIeeCNjUdP08SinR
	 isRT8PqmO49BUy+A8iN/9pwC39Rp2GWZGfHsSS1r2ZQwGyDKjD5UKiYUmmR+Psyzfu4C3
	 Kp8s6LSQ56caNn9m5l1Du2fBPBGZyUW/ediSB+USgoxavzbDW8ziN8dRv70KPF4bmMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/MLvt3i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6859606A327;
	Thu, 10 Dec 2026 12:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/MLvt3i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796906563;
	b=Rfm1EU5s+07r7FdndojTX7P6qizo2G4XNGeF5Mm7ylHOs5L75aFMiL07ozjAOkKqIGJ3
	 ecie1omzY8+GX3ddDd+ZcmyMqcuRqGNplmVfVhXjyRIemJb0CYppYPhL/1z1ETT1Nwdva
	 kZ1I2O570pZugw6S2u8nvdpHI2sTugo0J7KgnNltuFZXdraeg43qkIwu3zuYDP/jPBk9u
	 S43Mr4NGPC9gZSuTCrmGDbU0Vi/vEYBS7LChhxSfiwrqywbPT4GAKtswKWHHqIl15gTkK
	 322cTgcXCD1IoMUBZqJn2deWLIkQKo91zKQMFDkH8O23l/MPNN5sLiyQotDMTFq643Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906563;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6NFpZ+e60qb55ucfoEnixoz4NC6c8ieQtxHEp8Y+6pY=;
	b=rDiMhFwnCe3YwUUxFGHEB/0D+0QEl16voxd9WMIRRm0nGGpwF2QS//M/OGrztV1qvLuc
	 6dBb7Ns7EyEcQNAtJ8xnCPAArcSyx1H7BtYTSZg6/gQsT69kodPvlHaPa+taB1D+dBi3r
	 EALHWsYwkOej2pduzXKXJCNejzsm04K1OlLzlPqEw11TsMWC/781qcCr6Mi+zx66LTD2T
	 HSoJKm/0F5jTvhgLqoGLiwrM+XmqURBlhP/izfEwV/Q3TKTjqphM4K1Y1BoC7SEdNuybu
	 YIvqHBXkiNCOGl60Dqbo3FXHTe4fYTS5uJbpIhFy2bQTnd3dIMhFDsT6iPxNRGYVSHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 995441F00A06;
	Thu, 10 Dec 2026 12:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906563;
	bh=6NFpZ+e60qb55ucfoEnixoz4NC6c8ieQtxHEp8Y+6pY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R/MLvt3idipV6wrQNs0Lr757dg6GLqtCBQbQ43Yl6KwPXeE46xV1mPMy0OhCRP4a0
	 WKo/ji1lIGQ2We7XRbINHHu3TMjOJAuBtoppNtWuboExJNaSUqulb94nL4NNs2hUKx
	 UbVN+tejK5rm5v/yBHwkSI99M4wgUqI2I3GoNOex88tcSiJXpANQDcEsFSvhjuGam1
	 PXTYKgCmZG27Sa3B4KywVRdjzI7MSc0FDO2LE4OgrEFsI79HOGxR/+9/p7O4xrFhhv
	 mXtWN6Tg4k/pMVEQ6QIoCKainpCRo1yTywYdyCEdGRF3YSACngRWrNZML8KZhYKrr4
	 D4KhXq+s+lgWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 259015203C;
	Thu, 10 Dec 2026 12:42:42 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:42:40 +0000
Subject: [PATCH 1/2] iio: light: isl29028: Disable runtime PM if
 iio_device_register() fails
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
Message-Id: <20261210-iio-light-rpm-v1-1-db850400d4e0@gmail.com>
References: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
In-Reply-To: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
To: jic23@kernel.org
Cc: sozdayvek@gmail.com, dlechner@baylibre.com, andy@kernel.org, 
 nuno.sa@analog.com, linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796906560; l=1288;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=yXbokRJkoh4hvv0R4T6kLJN8enG7W15iky6HndvxGoQ=;
 b=o1nWYd2uu/liPbklX5Tci3rNAXXjFEjKCIZfJZVo8eTKn+Jv1tMOoDocN1Pz/v5JsPG65zCPq
 2VH6nisfWiWDWapWvowGZ8koqT3q9F3vsr30yUjIu/51vcH54dXYBi3
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

isl29028_probe() enables runtime PM right before
iio_device_register(). If the registration fails, probe returns the
error with runtime PM still enabled. The next probe of the device then
triggers an "Unbalanced pm_runtime_enable!" warning, and the driver core
does not reset the runtime PM state (autosuspend stays set) because
runtime PM is still enabled.

Disable runtime PM again on this error path, like isl29028_remove()
does.

Found with a static analysis tool and checked by hand.

Fixes: 2db5054ac28d ("staging: iio: isl29028: add runtime power management support")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/iio/light/isl29028.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/light/isl29028.c b/drivers/iio/light/isl29028.c
index e481ac908fc1..51577ab35264 100644
--- a/drivers/iio/light/isl29028.c
+++ b/drivers/iio/light/isl29028.c
@@ -598,6 +598,7 @@ static int isl29028_probe(struct i2c_client *client)
 		dev_err(&client->dev,
 			"%s(): iio registration failed with error %d\n",
 			__func__, ret);
+		pm_runtime_disable(&client->dev);
 		return ret;
 	}
 

-- 
2.34.1


