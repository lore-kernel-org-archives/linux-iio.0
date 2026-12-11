Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003063;
	b=bSWlFzYC8xHtgYVQY965gbIh8IVAy/mPkw0eIoXzGLUdU4cvcRCDrX7DiZh/A6z836ZY
	 4YHwxmF9m7jx7IwzcPk4bBilEXRlq8h/7oXsXz2U7vw0Wg1McUYCFLjSwIVmw7z5OsoAZ
	 sHHbFMT1Ok/+PQ2iJc+ur3KfMV2W5RYLMsVz3xkO9J9rQjrP/dAW5UpvHUHfJdKlVrvfU
	 KuLLzRcNz3puUytwUgeo/bD4vcuFRgnLF4Pfj5g/JCp9Y6jUmFKV1iWvgU09xTnjnqf+M
	 QUwAkyf7SPRvdtv2CevWMEbPVEhxnwO5kLdr4+grZCJ2YiFrWKRAyaV8FLgJdAzaTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DPUqQ0x/CpOA6UI8L6VMdLM2BjZ7fxnt89cucKFPTaw=;
	b=tDjO8to6rWREUWbq/ArvV9G7BJb6XDbKC6ZzwV3Edi8N8zEkgodftHNESDQL12wqa2XC
	 omyIsrNsuMm9QWSNi/UKfS65DjQF2RmoDetqWfGHzB3zYX7ZYyvF1WMusyG+UTCGAVv8O
	 094KoCTaW9P0JLh6rL6Y9mWYR3ahhwSj6uxIos9gk0eS4XUMFbmFYumuWKC49AjrarOuc
	 R79PXyX+srtjo0zjM9V7P7jtBTkfHm1rPLixhNJYbxAHWILnj2lcdgfm2u/FHH5MYqWUw
	 2vUN8kPlm4R6w8mxVqCf6EobSNgDj0OQAp5fc4rVXJXwZUT+D5H1V56AYvxJJD1+7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqPyxY4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D459E606A31D;
	Fri, 11 Dec 2026 15:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqPyxY4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A221F01562;
	Fri, 11 Dec 2026 15:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003063;
	bh=DPUqQ0x/CpOA6UI8L6VMdLM2BjZ7fxnt89cucKFPTaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RqPyxY4JIOtrQXcT+vT13Q1J/X67vw0smK+5Ieo2IDO+D5DpJx1ANxmbRhhBMacxy
	 ADw5fD7pWufiFr0A42Dgs50+N4cHsb1Jn3Go4mPGBgNg/YK/wKLerow5j7i63AKUUt
	 hOIfsQAOqlbqQUJQCRQzSFYLwY5Dz2YBWIdvVNjt+FZBdbw5rHhokTmBH4g0YqUvF0
	 /pjCbcaD9OtXAhuZ8XpdwmX2P1zfTLxTMqmvB4Mj5HC0y2FaV0WvVMwlnq3LicLW4o
	 zySyey3Mt/FPb21i8rvBj7ElSMKP4kBJbqQYa9e/ED+gL7nyiZTkVjMeL9t3CVvuxu
	 EFvfSccr7wqVw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jyoti Bhayana <jbhayana@google.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/12] iio: scmi: Prevent division by zero in ODR frequency conversions
Date: Fri, 11 Dec 2026 15:29:17 +0000
Message-ID: <20261211153035.4095032-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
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

In scmi_iio_set_odr_val(), writing a zero or negative sampling
frequency yields uHz == 0 (or wraps negatively) and triggers a
divide-by-zero in div64_u64(sec, uHz).  Likewise, convert_ns_to_freq()
divides by interval_ns without guarding against zero.

Reject negative or zero sampling frequencies in scmi_iio_set_odr_val()
and return 0 Hz when interval_ns is zero in convert_ns_to_freq().

Fixes: f774117c96f9 ("iio/scmi: Adding support for IIO SCMI Based Sensors")
Closes: https://sashiko.dev/#/bug/linux-27269763-4acc-4f2b-ab3c-b384b3803990
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/common/scmi_sensors/scmi_iio.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/common/scmi_sensors/scmi_iio.c b/drivers/iio/common/scmi_sensors/scmi_iio.c
index 06b44db71e62..0c121aa5ee35 100644
--- a/drivers/iio/common/scmi_sensors/scmi_iio.c
+++ b/drivers/iio/common/scmi_sensors/scmi_iio.c
@@ -146,7 +146,12 @@ static int scmi_iio_set_odr_val(struct iio_dev *iio_dev, int val, int val2)
 		return err;
 	}
 
-	uHz = val * MICROHZ_PER_HZ + val2;
+	if (val < 0 || val2 < 0)
+		return -EINVAL;
+
+	uHz = (u64)val * MICROHZ_PER_HZ + val2;
+	if (!uHz)
+		return -EINVAL;
 
 	/*
 	 * The seconds field in the sensor interval in SCMI is 16 bits long
@@ -238,6 +243,12 @@ static void convert_ns_to_freq(u64 interval_ns, u64 *hz, u64 *uhz)
 {
 	u64 rem;
 
+	if (!interval_ns) {
+		*hz = 0;
+		*uhz = 0;
+		return;
+	}
+
 	*hz = div64_u64_rem(HZ_PER_GHZ, interval_ns, &rem);
 	*uhz = div64_u64(rem * MICROHZ_PER_HZ, interval_ns);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

