Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537744;
	b=S+lAO/DPjV4T9smYCuKLL9StLJFB2ROEm0N/0hEiksUlPSWlkjib57e2jU20aA/LswAW
	 Sz7iPgOoaPZTyiRYA2UsE3p2jatcLCvvOeqS9zFs7zlM41+B0XtzX6Gmy0cpjSZZdm5+g
	 fckYgzc9SJEvcH8wqiXKO5wMQrmL9L8SMT7ROE+uttFpg1Lj/eJ26wNqIYYFKCAFcSLVI
	 Sc/XUUQhS35QNYVASyI8K8KYyTyzAjHMHoikERAHUSQonYff1f2LexiMsnG/LIiRdTjfu
	 DfFisN7A0BmfXjePmMIDiOHio+uM8vgoJ1a07SAmwDj4fK6cLHNtXv7wRtd2L1H67pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5lsYGnVOq14vgkrhAD9HDbLR92lxbpqiZffRLB7fHnc=;
	b=K07cyUJf4SgFjyrtv1Ci0hFHW66zfeuysR2qORufED/RnHtfMFtuEnsOCms8D96/2LvU
	 iKbSHwnhYSv/kKdEuZmlfzxWc/9yw/1de2iZ0na9tEG1S6eq07RKVVhJf/WVErEhlMFQv
	 InrXc+OEXLOUu3KkIDgYrXMPfXOzyK7p2LV5wqyJgMGy1FRycl3Fr+GJkc/EboB4Ilt4E
	 50q6YTjiPZ/zIFdHfS2qpL/vqeb7zcnpWAehQ07LtqTJgISSYnjyGnLM9erTIa+ZIrijo
	 AFCSopunhhHiAVoZdQLQV8L/NYSmvQYTSS6WYhSQHwo4e9uJsMwSNUxLCS/PB6THRsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/cMGJ58";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56230606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 09:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56230606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/cMGJ58
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so8906543c88.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 01:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537742; x=1799142542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5lsYGnVOq14vgkrhAD9HDbLR92lxbpqiZffRLB7fHnc=;
        b=k/cMGJ58TKm4xjIKCAvWX5V1UDg01iZpnxxqHjXYo9dnGmCTOdrf78VstORRfwi/6W
         PkJuDwSKiEaVazrer7c2C5rJvN1moSrVsOKiT7GUeie0xfKu2b2bvPRhcQc01QBLIBRj
         uel+2G6Hc3frW86sNb5AUTwI0Nn4rOxHKO8k87dFGPhAnEQtpAjezqyjTqwloaOtUEa3
         QJG/GzuQmrIE1f0L4TsHiGp8wNPB3OjlQUG9W3yW5bfmLnKFd24Ibr9cUkMAm9UEk2hy
         fQiqjgGayPdVfqcS5RluD1hu5v9odTVsKv6ukqiNaYAg0BQzWAzHFnFRhYhhROGB6MS8
         a0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537742; x=1799142542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lsYGnVOq14vgkrhAD9HDbLR92lxbpqiZffRLB7fHnc=;
        b=aXfWFZz3GjkD5AX0rra5mtK+btxwe+ljOK2bIpl6gCZFAoZjHRxWHB/v1EZx3agRL1
         NiWRUF4NWvWSCHM4jM+JZxuGA8D+NYVVyWZIWkf3w7PEfl4FwMxAliIrek3BSCDlqaK0
         IZ9qpHUKD3MQ9jMd7cXNDIl+4LFC9okrAkNb+e0iQkFXefkTEzIr2EEF1Sk3Z4Nx0ifA
         NsJK7DnmmH3+SwTdMs08HcfZ79bO0r43qAcs+zgQluNaBVbT3I7c7yuciHvzOYGXCY6K
         /+mO4uZTM/De9cjsVL3QVCmQSYEnonMe1IwnaKKUtw4pnIOHGumEhRc173uNMzVo/UzG
         7OVA==
X-Forwarded-Encrypted: i=1; AL+hErFmniguS+48mUmYizWmgf7+oUQgK3YgRZri7ltFUm8FfcYPAZsIVaH1ObpV80B6Ze/tZrENguK69uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRgFlcQnsINeOUoT4qbD+55xl1Diw/O9oI5ndBjYfPOT53ZubN
	E8TbtYF/Z2X/S6bAg0WfHbX/FDleOkCMFJXxzAv6Usttk4UFHeLXTPqE
X-Gm-Gg: AZFdTZeQX0dX28MLI03PnC/mooxlJlEDMJbXLB/EpgUb3xYbUw8Ycpp9armTxB+3z6h
	nf/fCMvxVejl+yvTdlCejAsDncO7bU9FgOUoZZ2QBOlREef1m9J720Zg8ODE4dSyiU/NJBc2syr
	2ulqSt0jDQidTyJjxqzu64tJoH06ptxZNMoySr3+HQU41p1kdxlI/YMhpqVnjWK+RXHqR+5MpuZ
	wpDcZ2z4vA6Hk+tn8uh0LJpG/hmzVOMdXxg5gUXwvlWb5WFz2EiLUwoMpV6VAnjvVYoAPDcuSa9
	2euA2TYEIEysFsE8hmGoR8rXp/tJ+firzKPJk3lFhSfMUmxZFSJ11X5VRBeiTYpaXwPlMsbgcDN
	LSZ0cWVwfcdNONv3Lk1HqXFxY+UPRCFA/1HKNzh1WSjcatrEWbWXuHgWq5Rgbt5Ay7ZPYyy8XZb
	OacVLm/T8Nx7EcqVaGZEck85hJ1DHMDCN++abNjmbKSTqtsn3YdCXSAMqflihoTGiXcFGMoJjq6
	vXtzHr0pNLyEVlIDyL0QeBkC2WxAeRAb7vuVShRsYh6cNlOkcbRI2HAcT/m1VbzVALDAUgRjuNu
	1F95B9K7Q+wUzrBOHSERqxVO6ZvuycHT4NmcvimgOaWIv433wnQzYUH74LDkdoOd4ZcCQqlzYCQ
	w9ygk8SB/q1sQFJn9z0glUQ==
X-Received: by 2002:a05:701a:cc9a:20b0:143:5cb4:30 with SMTP id a92af1059eb24-1c9b26d2be6mr22177552c88.3.1798537742411;
        Tue, 29 Dec 2026 01:49:02 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:49:02 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 3/3] Documentation: ABI: Document SGP41 IIO attributes
Date: Tue, 29 Dec 2026 15:17:56 +0530
Message-ID: <20261229094756.105166-4-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229094756.105166-1-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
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

Document the SGP41 IIO attributes for raw VOC and NOx measurements
and temperature and relative humidity compensation.

Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
---
 .../ABI/testing/sysfs-bus-iio-chemical-sgp41  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41

diff --git a/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41 b/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
new file mode 100644
index 000000000000..9e3623cfc747
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-iio-chemical-sgp41
@@ -0,0 +1,37 @@
+What:           /sys/bus/iio/devices/iio:deviceX/in_resistance_voc_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Raw VOC signal (SRAW_VOC) returned by the sensor.
+                The value is expressed in ticks.
+
+What:           /sys/bus/iio/devices/iio:deviceX/in_resistance_nox_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Raw NOx signal (SRAW_NOX) returned by the sensor.
+                The value is expressed in ticks.
+
+What:           /sys/bus/iio/devices/iio:deviceX/out_temp_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Set the temperature used for temperature and humidity
+                compensation during sensor measurements.
+                The value is expressed in millidegrees Celsius.
+                Accepted range: -45000 to 130000.
+                Default value: 25000 (25 degrees Celsius).
+
+What:           /sys/bus/iio/devices/iio:deviceX/out_humidityrelative_raw
+Date:           December 2026
+KernelVersion:  7.4
+Contact:        Akshat Chandra <notmissinge@gmail.com>
+Description:
+                Set the relative humidity used for temperature and
+                humidity compensation during sensor measurements.
+                The value is expressed in millipercent.
+                Accepted range: 0 to 100000.
+                Default value: 50000 (50 percent relative humidity).
-- 
2.53.0

