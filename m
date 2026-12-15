Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337810;
	b=A8KXEyMIi42Ml4FYKGEYp/wY7+5XthuiGDJPXcL0QF/kpd6c/oHRo58bJnEu0n7JF/Q7
	 qORyJCO+6VFG0VfkwHpP06/b4uakxFmr6zy29g9GiR7o09WWberUJtQf7yrd4uNvTtcGX
	 +BLlcQfxKaGW3iOWUt5LzHeDirm9xnKpbmmgeJc6eEiJmbPkwhxcQHtU+QIgyGQBqx79R
	 rmfDWbIaPdvZtG9JPUJXmZiNDvfMfL9ulJ5x+R9Yf+VXuWCK8VnVdQ1TBkUrJN7pbkNGf
	 Crfe5gnEyZ7KngRDdsbxduzkg9qziQeeYHQJ4Ti9K+fCZOmEA+kDzQX4sATsgK6Y6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9txFQ39ziYf0yTzwwgVKIo4rzscd/xUt/PEVtnTvHb4=;
	b=wIMsnaTm2cAzsANLLtDszIcHNm34YGPg+Jy+zZhm2mFU+IbLkvipPU5+ygOsJMkEjAI6
	 a5r3dZ/pg6skskzaMTZF1HYEQ95zBPG62EC0ThW7s/R2oZBg+IVQgpwrMUQN4y5X5Qb9U
	 jL3uqFIhHeG3Wc+0gUq1WEBP3uXGhLq444STwntiTWtOtT8TY0ZuN4DWQO47lXbErNjHZ
	 wUtG/bsy+xBD60pm1tHGiDiPkQZVoeFKiVf2s7SdwBms+jnOVm7/WZFJRi4pzB7HjDAf5
	 O28kCl/lyWFv/xiQsw6/JFjlISdFLQmmPBK37IwNQoWejLNzK3Ec4i3JRWR7LOavE7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F7SHDeEU;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2684606A321
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 12:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2684606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F7SHDeEU
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so544714f8f.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 04:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337808; x=1797942608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9txFQ39ziYf0yTzwwgVKIo4rzscd/xUt/PEVtnTvHb4=;
        b=F7SHDeEUEMYJMXQv2j6b41zklYRudra/nz9I3AgqRLnu3J5XHXmcouqqZHdX4ZBmEx
         zGbvRT9yI6J9Y7U8Wyz2UT9qgddjZs5mihXetpM9catzseAUTAt2IX6lHZtNiiqncoJS
         nDWlR536Ti8Rz3zRCqv87rnNtNuo6kvhqRrkJr0cUDd808YeXsaM7wp7LQhCsS1E+uuy
         Eez7LOnhCzedYZ9FNwVkuVs3vg+14jgwircL+WVtjMlWrFQQQF7syQRW6uRjclom2EKC
         d6MSQEbCTjUVx5z5Ifj9lKuiipNuv7IWCi8aUq1HPbWkkDQgkRY7gdTiyP5PpIyh1S3u
         1hkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337808; x=1797942608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9txFQ39ziYf0yTzwwgVKIo4rzscd/xUt/PEVtnTvHb4=;
        b=OwyoDq0oB2rj9xq31nWx++o3GmlBjbkVw12XA6lTr5+Daw8ePYu83lvkQRfJp7CXn1
         OK8nTY90wB4/Mt+poFi6Nwn9bCVi1R4L9naeUCF5sGrStdGANUfL4jQCKXc/iwuUuRuR
         v+O2Y2O2Nir6fYaAnJz/aVgyK9fg73/VlH+EPpmgiMSLDhKFOq9o3IvVg0VC6eDx+7Hw
         wfx8vV85BqH2e73v0QxCFbgh22B0zI7Jzl7eAkV9Z4mr0D2l5C8y9x5gSx2YpTY7isKE
         VRZFCEZsJvZVW98yF7KrYq26uGeYR6bU426SjAvlSX1l6Sr2Vz//zLUVQLKccLK2Gxsj
         op6w==
X-Forwarded-Encrypted: i=1; AL+hErFoPgmH5vJvuLMnkOCEZaR0ARUBHF7CVOUhJM6tg3CS37XH79DRNIu8EHh+lJ0i+PWIVJOiNJvESME=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo48BCkywjABOBmfaTs7CAjRCpAw5mSZ1yOp/TZt8VAFxerBC5
	ozES+rKe3L9jQX2KqbKOfwEVTxy0b9T4Np5f48GUzr0YvxsgdBUTA3a6Xzspmt4Qj2M=
X-Gm-Gg: AZFdTZcT1jTT58TakbN8jiwn2qrvV9SEi2AHZHZ96U5PtIGl++D+mdTGfFcCXY2AvHL
	hcCLNXuoeFJhEgR3xaTxT3nJquAKl8RxkIOI0DgWX6mEs8BUlmMm+XOHP2WysdTr1EwVRlfuqj/
	QoghzdNfXlHDgy1yZAKtE2yA2X4ypcv/qEEqMQL0vzUhjMk6NDJWN/KtkrXWUORH9rvvmeLiAAE
	2CPRsf5vs6OjJRGSw99Z18YWkFrvSrS6TaMi3+6b5pjiLdWqjMS7cZRDPeMLSlgAWah+Q9VGW92
	KX6Lb1vbReCdHkUF1awJJHn+mvDYgcFr8fiDcR7LC8tHjbo4gMl4rvISRx+IcqopRaPxKM4GQ8m
	315AmEA0Y5OhOLrP5bSFsjTe77jMQcLJPytr13zHUvA+gZ+Ey26SSgl8XxnWGzXAj+7qQ0qQ+l7
	RuGVaLQNHLZKJe8DBQ27nsEnnsnXW7U1orZ2uKZ35NKdfq/UYPqSpYFEOp+s1krSswQhz5BS17z
	L/22Xru0//QHR9Yb+YL5sfECJnzhk7hK7mGZ1rEkfmTyQxJVlhVH0IIYhtdfjMeG8pb29dpDZ6e
	KSLVweIvVmsghG+853OtjXkdww1lPwUeShct93yKBs3IG+3kKQY2yNVBfki9ad8tOaTD4FMYgQo
	JbKcHipFZAJuZ5CfYfT3jjUR4R7CpalU=
X-Received: by 2002:a05:6000:2990:20b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4e55aca4b33mr12310568f8f.45.1797337808342;
        Tue, 15 Dec 2026 04:30:08 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e96d4347sm605128f8f.9.2026.12.15.04.30.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:30:08 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH] dt-bindings: iio: imu: bosch,bmi160: Allow both interrupt pins
Date: Tue, 15 Dec 2026 13:30:06 +0100
Message-ID: <20261215123006.81937-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

The BMI160 has two interrupt pins, INT1 and INT2, and boards may wire
both to the host, e.g. to have the FIFO and the motion interrupts on
separate lines. The binding allows only one interrupt, named after the
pin it is on.

Allow up to two interrupts, each named after its pin, as bosch,bmi088
does. The Linux driver looks up INT1 first and falls back to INT2, so it
keeps working when both are listed.

This binding is also used by PebbleOS, which is where the need came
from.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 .../bindings/iio/imu/bosch,bmi160.yaml           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
index 2cf8a0c7eb4c..a4a724a2bd03 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
@@ -26,15 +26,17 @@ properties:
     maxItems: 1
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
   interrupt-names:
-    enum:
-      - INT1
-      - INT2
-    description: |
-      set to "INT1" if INT1 pin should be used as interrupt input, set
-      to "INT2" if INT2 pin should be used instead
+    description: Specify which interrupt pins are in use.
+    items:
+      enum:
+        - INT1
+        - INT2
+    minItems: 1
+    maxItems: 2
 
   drive-open-drain:
     type: boolean
-- 
2.45.2

