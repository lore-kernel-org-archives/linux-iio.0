Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159145;
	b=HWVQrvJ+z5b1XiZPwXoB5dCZzpJgpgtb1FThojsZYCqiZlKi5ypqECLqc2fEFUXaK5MK
	 1w2qa3sabg1Pb3PxzQNvew1dQwcHwewHSAydYbLc7J/qdBJzOtkoBq927ctwFv+wwq6C4
	 7RQap7EsTeels6zjC7Kr05KJkT3/H04CSOV6ydxBhOCsuYrWElgaXSaM0dlmtYbQl+phd
	 DrT3gRzZaVKd6J48ExloWSqTCvEUDx2Q+WQv/OdFyW2SFcRBku2Q9KOjhmTN2QbDQHjNi
	 A97E/Q1pcdUl64aNJ/jjzCNFlNCla0+XYf6K9kaUa2OmsFwIaRrxfR1P2WvBSWKBeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y1I6Q/OTmIdwonZFg5pZVg5CdNxqM7opgm1b0EJSeBk=;
	b=Drkme3JkXw/EzHGn97NF+mA7mTt7RFUWU1OquCuWIX8CG8lKSStoJmizvGaR43LENMBA
	 hpJBuhm+aWZxuN+gP6pqlTVMcOv2hxIGBdf8EYjhTpN2tpe9eE4Nuk2W5TWKpQKF7e8If
	 oWVzLvo5kswfKVNcw27p39jI06uhRsyH3Vh8r1ZRFi9wtWdyZ7IP53ox4qvcXctXDIy/N
	 j69disratc9Fno7FOKNm3tAueQchzLP+XndWDU+/4eDQ5X+GLRfAK3Xw6IC8QZxGDfqTo
	 VArED8jvmXnhc7Pza1OT+PcfVUmS81zMRDHE4/ibaPbTKe7dl+oMveNt3vtjnkiMGKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEQnwwbY;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF26606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEQnwwbY
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso3501913eec.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159144; x=1797763944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1I6Q/OTmIdwonZFg5pZVg5CdNxqM7opgm1b0EJSeBk=;
        b=hEQnwwbYjKCMAEZSHCG5OICT56t413LqGUBMES9g+nKrjdRQJb5e+lI3DltM43Kfk1
         yHbE45yHypY9BJoAiGzNLVpMFk+9hAgxWosU+HDY9kbfUCwwovGawvXd3L4gncof5mWi
         iAqdwRpT7XkWIVLxxudU/Y9hv7BdurYkpUHZLg+N9dEVQYIgUL2n+UdvfMhgsF6aruik
         jXyW/eVcvYuCEKcCqatIi5pgEGWWmVyniPWiS0Gtwa6sGiDTG1gUep8r4u/j/mj64VaK
         g+A6sZZg+oG0rJpCiYuKcNHRWm8o8oB9znnaX9CMVXUNdo0ej5gj0jGshImHn0cmuCwY
         xCnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159144; x=1797763944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1I6Q/OTmIdwonZFg5pZVg5CdNxqM7opgm1b0EJSeBk=;
        b=n3qPexEkqMD/rmq2R8cBF3ijZJMAg1IPeVqBz9uSuwZ731wzTWekxUc0V9o3iPoviK
         yfS2tntUISzcWNoaMyJ7XjYEa3LYqq6bMPBSAFDXnoF5pTzYTDEADixe7qcIubc2075k
         Y0CmnK5dodufeUj02xjh9bz1oyJbidtR403uhprr+kFD13Mx/WoGE0WGnMsadw1BqQuj
         HcvOAk4CmcF9JmT/l0pce7E2/OdQpabSZZoYHWqjloMRvag22Xn5GtSjk/hTXXv3ICJv
         9/7YDJ7ji21yk9jjz1gAGahnOECm+TCU2V1cMati25GP1Y67QNOCI/hZNaGDViRBp6VD
         UUkA==
X-Forwarded-Encrypted: i=1; AL+hErFkO0u5vPNdhotRCCsPr3WxR/HRcqsf+hacbgZ+3pSfMTmrjAYWRp1mP6BuqsrYwrTeujyIKKBNFoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLlSBHJSW4G7+iulliUOI8MF3y6QpHCZnI251tzv0Q2OorayK0
	7f0fE3Vrr8Zvd5z0GtPMWWdSOooQKRonipm1Ionz+wXVUlR6dw+1d5iA
X-Gm-Gg: AZFdTZcc13j3X+YEZKJpCF/VHKYQ5ja2bhEJiYPw8kWF+RaQfs5WqE2izdQ9jnyKQVu
	PMQawOFEQ6qFmI38sZAOWUmRTRaqGD2pGtPVZH/JdpqanLfnwgKFKGRu6L4ppslved4SmEY3ria
	53PwHIs1wn1ixAV8VmH+I5ELBNr61tCFSOI/ZC/4pGqxU2fQBnTnZ+Pdl1Hr92O2w1CITN0CAsP
	Z0YJ8pePZysKJjjNNj0wg2OI3jkiVyM3sYDciAimJtK9k0PqE5fc+ImsDxf2wReCjq+ArVBH35H
	7/i76Yo9ogcYoGP0F4ihKkAj2ucYknDjhmwKXgH+48q2z6pZjcZZ1WExAg+MJs7q0Y8r0nVuVjG
	/r+5crUfs2wpe9rTx52louSEYMUbQQDuA+6vzSyh3NBZrnooCpAxRwZBs7oiFjj6j/gZvw8wXm0
	zm/oYvjTgMwqTU+JDJf5npGXKo9vogHs5e1RopTrn+TTRLWdSsT4Ee9CJtUkH2Uu0G3gvZyqrxT
	hKGeAdaK8m5G7GjpRnAR24w52aHbJAYmxp2+2nyjSBqUT21UwP3OMCriuByQXOlRTVTi72OCPe9
	iflkqdb40KhIbUMJUB5DysyPv74oD6vRmDDynSqF
X-Received: by 2002:a05:7300:4313:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389fc953202mr3655794eec.25.1797159144103;
        Sun, 13 Dec 2026 02:52:24 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm16620173eec.20.2026.12.13.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:23 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: light: gp2ap020a00f: shut the sensor down after unregistering
Date: Sun, 13 Dec 2026 10:51:48 +0000
Message-ID: <20261213105148.236017-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105148.236017-1-vineet789thakran@gmail.com>
References: <20261213105148.236017-1-vineet789thakran@gmail.com>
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

gp2ap020a00f_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a window
after shutdown. Enabling a threshold event in that window turns the
sensor back on, and nothing shuts it down again, because
iio_device_unregister() does not disable events. The shutdown in
remove() also updates the cached operation mode without holding
data->lock, which the event and buffer callbacks take before changing
it.

Shut the sensor down after iio_device_unregister(), when no sysfs access
or buffer is left that can change the operation mode. The interrupt is
still requested at that point, and the rest of the teardown order is
unchanged.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.

 drivers/iio/light/gp2ap020a00f.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 5654bfef11c2..ccf922ccf37d 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -1636,11 +1636,12 @@ static void gp2ap020a00f_remove(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	int err;
 
+	iio_device_unregister(indio_dev);
+
 	err = gp2ap020a00f_set_operation_mode(data, GP2AP020A00F_OPMODE_SHUTDOWN);
 	if (err < 0)
 		dev_err(dev, "Failed to power off the device.\n");
 
-	iio_device_unregister(indio_dev);
 	iio_trigger_unregister(data->trig);
 	free_irq(client->irq, indio_dev);
 	iio_triggered_buffer_cleanup(indio_dev);
-- 
2.43.0

