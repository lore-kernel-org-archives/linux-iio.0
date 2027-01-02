Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882124;
	b=SVOSzOSEYT9u64ekHPL25HZkLdwx4Nj0+OnljxDbDrz3fgcCr0693GupRrFDfCdsNliz
	 mX8PuTAHxBvSz9rpztYDajKOY0pRLnETtIFXy8cVYER3OWn9iZNL5yFrYgltOTzvnbGwu
	 f3yebnWZYJO2YixiapDZ22vIcLobhF0xCk/uhKBxqtY/avU7ufXC72amJHn0uqc8stZQG
	 4fhBEcMB6+Ju9kE49C7re+cF4A73aWP076uCnyTDKdo6hilK1/dglvGV2FTEA9bfdADO4
	 ldRMU0RdPgp9XjBT1+IaLMMeMUe1KAkjyIuR8pSUybJvnfAxnz9Sd0hcuYxtl5Y651w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
	b=CYHp50AuDAroKGl4odXfvWA5PSU2QHgamsn556hVi90pITL51HIQarXqBpH2SAyfJqIN
	 DuOJzErZmpmevt7wGjJS/okNzbCc8CLtXtFdsPbbQK7niNLYB8hhYBGrzog0voClN+GA4
	 tA9eFI/9ADP4zUh4sCwmVij59frpFZ2K6zP0daIj2D1foZgcph9HVXUX61dvwvM2oHOFl
	 4Ep3CdrU7mN0cu65kincm8ms+2tdzyLVQjwB0mXic4K0EvGyk1nEXL2gpuRpVnNE0FNp5
	 HKq1ERdV2NKgETS8leP8AYjeZWZD23VRXeNjB327bhr6lBAiOaMmNqkLZRHYpcUcbJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRA7QkSH;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2C4606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRA7QkSH
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso20628602eec.1
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 01:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882123; x=1799486923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
        b=HRA7QkSHJgb8214lFqGi7mjqKmFWFBxOaTXGnAeRMco+qHet1hpDLIdUEw5Ps99UGr
         Byqf6mGWsAZH6w5VrKdaX7e4mccnrOJAWbEyqt0sMeERTE5h30D66wLVYaLYaoAyire4
         2ZZcRIvXuwhNENtVBxXUqPmjAgOVXknydmNUypkea6T3AEYIdrPIwVlK61SyvF2RgYA6
         77wE0FyN3FLxrwhXLgShDWj0xUPcl18Frj5hp8e7FDVDh67P/H2C2HLn/JJ0bN4JBdFo
         SYwq9LOfSi1ERXdqCNSaFwX1Q5FdlcxxN2Iyqt4wX6VTLoHJ49ACaT2Mkzqy7KWYX23o
         ANZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882123; x=1799486923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
        b=04G0hfZ/iA1sEs1k0DOCPPgb1is28LO5MDQ3V3+t9FEbrWmsTh2ebRHPbhtTg4sx/w
         6dDZaShsX/ir/CweR2jVCFBpmhxDQ2nMS2LHw1tFnNNdbelSN6u1vGQe9nKzhfrDJkzF
         nOfDfqZdpDsATUnvVAlovl48se5gbAPuZrTRQ5iH5l8FYAQBvCLXpPYbPtiir0Glor8x
         R3OwSi2rcT+R+aZg1zAoyNjPCHyaPEn4hG6UjkrBJqMn00gbZxQag2fyLy/e2e6tNEGE
         G9QjaKvJrN8+bAawtJNaHCEzY2Vt6xAWHbd2ahBcMdhqCz2qi3UxTX8PeGl3gufCQKdv
         X52w==
X-Forwarded-Encrypted: i=1; AL+hErH1NYYDgK0m1g6zmq1K+go6t6bhWo6hwT6pMokK6QhP9maFMyfuWoYzoNeWHgofei10qQAd4rLKAsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGHW03bbk9qZZEqJridLBOaj1iWYpxO+GzZ5V9icUw+4sKWtk1
	yeYs9zs+7R2Ju6b3aaAqjt7xzS1H7rHvj926R8ysrMoCiwkNBupHr3ad
X-Gm-Gg: AZFdTZf+8FYWdiSgAiBIde4yAvrohuKiJYQQD7BloiPOTYwvWxPaxjHvuyZcaxY9iHq
	mYu9C11yW4VTtxUXZMee2Lqur02Rw3L9YRjVSuBh461Sezr0EXKCtERdyqVPANi9E5PjR8BN2yb
	xs8uBPJGeyOEqKKhLuVuXMLKq1RLkuq5MJC6R0RYKT4zNzgZk/X/TmXH0k3mR/sChCOCUQqAnak
	mHHxH4CjTB688uEb4HJwxU1HnwhioN6xZD41uOz56Cwf62Wu1ZWffZFAVQE3J4KJRjtJwc6Q7gg
	9FBIazjQbTf5u2KgvSCYpg7NxSst2g7nepEx/A5zYU5r+QK/uHBMCfHZtAuUgV8ScFyg3hGbJO2
	BMeO/97xQU/IrtprfoCck14u309l8kRIRxr3qFqKMp84dUVH3ee87DdPg6xVezczNljK4tclVAU
	IAZyi4/eOwP37mvZGNDvSQslusx/8d/2x8wkD5+sQ/aHT8P8IIIijGDkwk+cRJhYHyDDn1s63xW
	bDQxZcCNuoij2fbXafI2ncd0fyDDt/dBlrhWKsH3Z8rCSHlQI3LHjcBCY7iwOh94m/uDk3JVRvC
	38oeMESIxsWPIJsoyOR7nyDxnTuPBrq6UBGOF1t01onMWDl+T5Ytj7UPC4U6Bdz9e9n99gZENp+
	H5DhVXhQuCyDnt3InDdnbpiZr3JvYAkoljO8Hd73ba8r20U+buTBjW9u1ibkbhrysKAxdujEjW7
	2aqe6gmJFMUxDIT1YElEIbEV8OSO6cF0wWHwNo8N44
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr52120323eec.0.1798882122971;
        Sat, 02 Jan 2027 01:28:42 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:42 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] iio: imu: kmx61: take the lock before checking ev_enable_state
Date: Sat,  2 Jan 2027 06:28:32 -0300
Message-ID: <20270102092833.58448-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102092833.58448-1-grondon@gmail.com>
References: <20270102092833.58448-1-grondon@gmail.com>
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

kmx61_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->lock. Each axis has its own
event enable attribute, but all of them share ev_enable_state, so two
concurrent enables can both pass the check and then each take a runtime PM
reference.

Only one reference is dropped on disable, as further disables return
early, so the usage count never goes back to 0 and the device no longer
suspends.

Do the check with the lock held. The runtime PM reference has to be taken
before the lock, so drop it again if the event is already enabled.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 30c173e..8c1826b 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -920,9 +920,6 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
-	if (state == data->ev_enable_state)
-		return 0;
-
 	if (state) {
 		ret = kmx61_power_on(data, KMX61_ACC);
 		if (ret < 0)
@@ -931,6 +928,12 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	guard(mutex)(&data->lock);
 
+	if (state == data->ev_enable_state) {
+		if (state)
+			pm_runtime_put_autosuspend(&data->client->dev);
+		return 0;
+	}
+
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
 		return ret;
-- 
2.56.1

