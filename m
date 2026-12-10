Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906563;
	b=t1P9usXxC2WJomvVKcEEBDljWjDWFXf4aj7drOyEtzwES8H6eDq1SrYwMGdz4dDIJSDT
	 s1LcrFjPgJ9VOSpJFuIh2AuXITbtYrlhI/pQCLKYD1EYy+ftuTUycWbmiqRzwjk5AF8Wv
	 LZD2ZwUj7graw7gsknSvLH4SUJAlyEgmsbgby3YAYM7hq8iU5IZF7pGgrJpCBurgkDS4y
	 kfKsZyIueRFkafI71PjazTFXCgL1GOQXQemL+ZwjtJlAOxacMbkYuCTqkPPBLW1qcQs9S
	 Y0m+Kci7Vk8ecas7u1Tc6sFrm8zCmc81+K4I2rxuhQxOKNmZN42HNTVAmNjV6yrPVpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906563;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Op0oFTrfs9UBRJBZxSFRiNSSfqw3ziTkARk3p1Gk04o=;
	b=sYXANp4m307upsI+KhnsFtMPvyOAViJJcSUUXcu9jli+PDs/fSq9gu4Z0omj5425w06F
	 pouEQTrGOk4x9bp4Yq8vAE4iK0+RFZ7wPV1IH4Hn63XexZSEE7CAiPMh8GEFiaH1GEkvt
	 aYqTCYf9iumihOXjvHm6AmJkWXmpPEjfNawQIhlbbJ9TSWE8OZeX93Lc8v4kcOLJ19cK9
	 miNIrcCqvbvJXlvTdCgL01JN0vF0jGy7d5D0bkONPWlvfkyBflzOZ6sAdVGD0oNA37zPY
	 tXlZFpEQIeK5agprwy5pmz98hnAGVdxx0Kb2sFoFQ3zQVsvdhh6+VAB/r/EUdsZA4AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+F8zVuf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB523606A32E;
	Thu, 10 Dec 2026 12:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+F8zVuf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796906563;
	b=2sRLbzVxonpKxR1aOoIrxQ2I2w0tKH7Ue2YsYXjP1rVk+RhqDt6iDfZDPZ2qiYhNFYes
	 2FQA4DweqyOZ703xaURk8kewcgv49x21v4QuH1ekYibi3L1mT3vbxaFaUaSE/27bKwy8h
	 AkFxUVye5wYnNdBPBDWWIQNn3aIq5Lyiwh2gkqC2B7eXq3cMn+4T1d15ncRjOSxEfE7kH
	 GPGiGcj8b+8yjCQrssJlbDqQsF47cqELrsZWRLsHXqduzIO+kxBFHATt3iISkZhZRE4VN
	 7FPLchGRbbs+ENW/w5c4gXB1joz+721bwbmBrdqndXBjumDoavQ6QoxuySAxEA8HR1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906563;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Op0oFTrfs9UBRJBZxSFRiNSSfqw3ziTkARk3p1Gk04o=;
	b=wD4aECU7D1fD+U9fRHh1UhoQJ9zhFqtP5VjktYALlWS7+THdUsU9PR0Gz6BhLaGwR74O
	 JmljTCp2G2o4Eyyp/qV4ZBu7P8ZPzopDx+4mH4r0sFChD+aKZWP47MtjCi5+8z8J80PBC
	 GXq3qi+fZ99FPNVhOIgtMSePT6Xx1UTwfc7/w1YuAjGfW68T1/z3FwNfuh0No1LjX9S9n
	 3AVb1n0TdxE1xgIq3Gghbg55Xy9OQbHsI46RXgJSqnjSlYvnwDb4A2kZKpm3G5CuWQZNo
	 PM07vvGOiqkwbmnhGCDG1ek8QoM9PvXqeySSstZ2ysE//sEky5leiLRMYimGW5bvd9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C52CF1F00A07;
	Thu, 10 Dec 2026 12:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906563;
	bh=Op0oFTrfs9UBRJBZxSFRiNSSfqw3ziTkARk3p1Gk04o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j+F8zVufJRS/cB3HDAZaquxzGmyOgEk36KydtYwJByZQvkeGJ5zFNoJ9jvyB1smCr
	 jW4hAZEq44EQQ1F0kG1ix9CWxJT3RA/QXs/240RT8qFoeid+VrDB6zXpSRAeJXvmY7
	 kzMPJj0NTMRGTzpf3NAjUnJoC0SXVjbbNfOW6c6byW2kuw1UCynUOBCK6VlyMkMXmQ
	 KK8S2j9oLmmUxwZMmHDycSrnnHCp7TItiBcBISv4C1Ha8HP+JqG64YGPqTQ9cMWcYb
	 tvZR/wfkx3j35VmIZE/4nRB9GHYCbXCaFuhxwjmXGxSIQ7o6uOk0+9tCR7ZB+7r2uA
	 sCcgzFfM0mt5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5272B52047;
	Thu, 10 Dec 2026 12:42:42 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:42:41 +0000
Subject: [PATCH 2/2] iio: light: us5182d: Disable runtime PM if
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
Message-Id: <20261210-iio-light-rpm-v1-2-db850400d4e0@gmail.com>
References: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
In-Reply-To: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
To: jic23@kernel.org
Cc: sozdayvek@gmail.com, dlechner@baylibre.com, andy@kernel.org, 
 nuno.sa@analog.com, linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796906560; l=1476;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=4FHeCyqhogeytiuI04Ov2CFHtnlXFIEKAWMzNg5UxDk=;
 b=Qo3//ygbkTIFJZXfMAjRD8fK9zKoievs68cxBeqUr9/TvVWUdtJxcjJn52to8MQEiUA6M3vb8
 Y0DBYzXOmN5DjfnU41TNis642RajbUh+7eIVBXuYJkimLBH5ollsQFj
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

us5182d_probe() enables runtime PM (and may mark the device active)
right before iio_device_register(). If the registration fails, the
error path only shuts the chip down and leaves runtime PM enabled. A
subsequent probe can either warn about an unbalanced
pm_runtime_enable() or, with default_continuous set, fail earlier when
pm_runtime_set_active() returns -EAGAIN.

Disable runtime PM and set the device suspended on this error path, in
the same order as us5182d_remove().

Found with a static analysis tool and checked by hand.

Fixes: f0e5f57d3ac2 ("iio: light: us8152d: Add power management support")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/iio/light/us5182d.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/us5182d.c b/drivers/iio/light/us5182d.c
index b269f5622cb2..62b13c290f0e 100644
--- a/drivers/iio/light/us5182d.c
+++ b/drivers/iio/light/us5182d.c
@@ -874,10 +874,13 @@ static int us5182d_probe(struct i2c_client *client)
 
 	ret = iio_device_register(indio_dev);
 	if (ret < 0)
-		goto out_err;
+		goto out_pm_disable;
 
 	return 0;
 
+out_pm_disable:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_set_suspended(&client->dev);
 out_err:
 	us5182d_shutdown_en(data, US5182D_CFG0_SHUTDOWN_EN);
 	return ret;

-- 
2.34.1


