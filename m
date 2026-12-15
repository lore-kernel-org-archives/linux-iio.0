Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=QMq4ZjYPwVOPQ+rydW39Pb3G2ibIDz9/gPkkeqzdPy5CO4iIBGhRQWkuA5OpFOwmLCON
	 +cza/mS186JUrGALvVW2327ToJkePB7wlp7R3rzphHugN3BOgyAMsH2z9rT5qtJ+od2/R
	 9rHTbQLm2mUYP6VM4Q9LXBbR2AyOIw+4AwiYZEx468eW2MnlyQT0q8zppnzWbzmqkF/Y6
	 3cj7vuHfArvCZ82J9a3mx1oIilMNMWIrX27HtZRcLd4tHykzI6o47yjM48eQew7wufx4a
	 GMg+V4+Ua1gXA8VQ9vQDA47kBlrIa+xrf/AgLAXuP+fbXQRoyi88y0CBnWcQFIWfd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
	b=ABFr6Cj1DSfnDxLA6bgD9mlHawEdVR1FqwRfmUNp5IS4HwUsCxI+Xg2s25Tut+MhM3H4
	 BTD3JLI/m5dSmgwx0D+62qKT9bGyMz5T3NKUxqQjoIw+BuKRMmigRqu/jnt+XraYojPaj
	 G7tHkY6cBIVwo3F/RO3qrw6p0Pgr4HMwlbRcOnAxYefIsneTfAckWVX0sn1P6xDA5UxMu
	 Cng4OGLSSR4P7yKDpFGA+KTsah0jzC3dPh3hTpAD2OIBSE1q3we+h80BB9IByYgAbQJH8
	 7V+Cop7TznOw3YOgry29d0MO3+Qv5B7aApSlgaUfK9fRY2liInd0Z2UwPQ4pZ3v6bEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE8E606A6BB
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE8E606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52640e8b95so158679066b.1
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=K4ZfzteZtCGhfEDaWBmfyVM/3YEOu31yMjkGla24Ly8uXbM05I8xf+u7+dHPKiyV25
         HRKJsqCw7kdwpYCoK4c+ZM3C6a58WAMV2k4ZR1wVhO1ahiQdhyu5hb5JFWfWpGkFeGvx
         TYPz7L5C6MKsg4RRdEzp0zBA033nQIcx3Zmq503HHuGqrvha3rMJqUrftMo53GtOiejl
         ArvgbpJhezi69bB/CGdPA7WDG+1t3yq0Ie07kL+jkdZNAYcMQxjcfqfqNB25WGR1LTSm
         KVkJECgL8riy5gTstir8yJOGgYZv8t6h0oIybvCoyWpMhliTLS4qPIDRGwpH5Bpu4n14
         zOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=N7J4MCXnOKFeXLkTHogKjLYIeTmUQjMICe6tsnT4NSDPoT9n8JXcYtJJUqdExJDjm7
         AOBEyJXivjUB9elQa+pjeia5WVhadmc/ySWulZj5+B3gGC9J8KHbJHWcK6jr1aw8at0q
         /ylevGuCw6lWR9WZOpLuAwo8AvhpgYLasJWx+hGiEA5SIN1onoU8nGEw7BfutHghfY3x
         2WiGjg6jzE1YKWvzjQCKrnPQmQw1XkstzFVBbT93madFr6QSAA021zBiIFnymR4kb9LX
         0DESuJF+crdeipfcDNAbdvDHsnztxaJJvo/WB2WPQ7hxgmAMZVMmRcYRp3MzHPUUB3Cb
         MrEg==
X-Forwarded-Encrypted: i=1; AL+hErFqHTfLcuOmsf52szMqCzNzK/TXLTc2wpVfMhDPUJ4OyEFXPqzlHuEoUlNT5fL/JnIFzdguyxiLJ/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+PqVAbV/SeB5DA5nupzsmKxVmvpVa5tBDZMxwKFAUyYRTWT9u
	wFL/MGABcPuNpVADwFOlPf4hi64Fn+NZY6OaD2m71m6mh4c8hcgFd6RNv+u3E44CSZQ=
X-Gm-Gg: AZFdTZf8CLVRrkvxHDAxSCMy+6r1tZAkZJ5FYhxpi04p2+QaQ2rU/lTx7oqoXQ+QbGr
	yXCUy4CCwZ26Mop4AwH47JeDaJVbrp9+YEY+u1xruLfJiVqvNvVBsEFHwmnNNDpduP5cuaSsHY5
	Ps6v6wvisyzVgvHTySwI2h20SKfUiwknEPZ82pVQYqGcGh+TeEgs5e9bvHruEa3VTOcxxRk3WMA
	hm90K4e5iITIze+ycP6uYl8hjRavbRhd70kRMTAQ9VcdtV9qGMo1e6/uAGQb9HXXB7QRp2naON1
	JUyKnoaiLc+p2Tk46gcyy4yurpORqeNi9vBO5VGuwZ49CbVungz7GNfSQCUsdzptlQpH8YnoPZF
	adXrZtmpJO6g4VqQg28D0PHA+zDUb4H31B81CzJwsCT63ynilekd5652iKoL8s1Z5tqEybC42kH
	SCOhwhhLdATiCk5xo5xJ+EbzANwR1p/C1EbRUymQBUqdZ0SQyMcIToUIojYTWgVfg68aGIHR8aX
	0xuPb850gYnNNWNaDPOEkH5tsC9a+v538vAX1nDgnMJtwGZCQSOHH3paTEK+zqVMQohPLdWW4xV
	pwGaa6hegfuTO5jz9DTfF2+utA8Ojm5AMhwX6eOmzUPf09uERC94Gkjic1Wybe/Y/cuQ8Emt3bA
	yRKm2ml7azFCR9mMTVztoofNmBKUtWKdqzwmwP7c=
X-Received: by 2002:a17:907:c389:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c55f39d6a90mr771888166b.49.1797349468495;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:16 +0000
Subject: [PATCH 06/11] iio: ABI: add power, current and energy attributes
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

in_powerY_scale, in_energyY_scale,
in_currentY_sampling_frequency_available, the label attributes, and the
indexed buffer scan-element attributes for current, power and energy
channels are missing from the ABI documentation. Existing drivers create
the scale and label attributes, ad74413r creates
in_currentY_sampling_frequency_available, and buffered multi-channel
power monitors create the indexed scan-element attributes too.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..3652afe64ebb 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,6 +112,7 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
@@ -503,6 +504,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1528,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1550,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1614,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2202,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.56.1.987.g2ec0ab4260-goog

