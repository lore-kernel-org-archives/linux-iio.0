Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968438;
	b=1dKI8Unbtd+wrakdhT9JwMIlh2+kjjVeyYXJEbHe0It8luQib+ZsG7vvQuIqNWJ+77/e
	 PP/W7z7LasJ6wLCSSWLGVlcqphnCWLiMNH7aOFBtR9ztLz2VyOn0Ur877lJeYAcT9rxnH
	 iUNkvXk4XqsoyGJ6sH86//XCdSIh8NI94b692L4V4Qcm4EagVFn/ErwDiamDWYDfheS64
	 DsWRxI8FT0Cisvj35LZg/wP2F7EMeI5wcdE2kFRRtsJ2QJEcqRdTaPDiNEqhcZg4DOO0u
	 9Qqt8MAyrBqIki5fyZTI0npLrJqgafFyMZJNU8w52IwmSFPi6+0rx+e9meDTP4SYtOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968438;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NlzSZPKUv3PndtqjgN0CHv+yepOQbktFwc3XAj50aYY=;
	b=o2HtzMJ8pFt9isixBp8hqq1JwoX07dVfraN4IOsmpw8Gk7yR4FiJLlP42wCZ7f2dyvrT
	 wt20cXQYQ/NVr/7lLErSqD6YO2Kp5SLp2bDpfJAgNjbW1e8yVpGA+VmMMydMvP2NoNTaj
	 RyWwHml9D+5rQgnPaUUvVzxehaF7s97OCnPFGfr1+Jjv4RIQ3EV1xxskSCiLsvsA8eK13
	 EFWs5P/tSAJWenIfGVAD5NUW8RzYnQD8kBOAcasvjWL87ncUqLhprDS7mQ+XI0glbXjTc
	 PlMIdwDl/MXUmgKS/Ulix/90PjuJcyTqDfGBLBqV3u+WLj5H8ytDZKxJO2nlyL3cKIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edRxVCIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA13606A325;
	Fri, 11 Dec 2026 05:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edRxVCIN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796968438;
	b=ywgY9r0s+azf+KKQ/GQ4zsnIWG9XEZYQVAl3CLPpRbZ8wazs8tcSzH1eUU5UDIzrxKb8
	 E8JtI/4rmM8oTGI5u2p1JbWz5glqO7hzd5sDExB+IWcZFQSbcRd5RIj0AaB9Kb5oNO+6K
	 VGE1Svyb8LM0Iye+DYVvofk6tqmJr0IvU0iVyC/uYtA2gtr+ydr8HSBa4S7SbnPfRl1FK
	 rxwizDIAUCoQ+bRzsK816KqYPHyKW5qdQERtX1cNsqA4C6pK5NMZHQdSbGiXEuGVVc3T8
	 NRc2jiacU3QMuSfH9exJh2fgr1ghHIgcfTC8+ipcb/Qct/Hys7Bp/8/h1g9MQxudY/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796968438;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NlzSZPKUv3PndtqjgN0CHv+yepOQbktFwc3XAj50aYY=;
	b=qV4VgZAp8PT6XIf+aZFhjBi237g+k+OZWCyJHrL2MTobuQBHhTAqKnuvummSiyo7dYIm
	 RqnNIoP6uPr/zlXh2JJq0riZBqJ45aHIDXu0eIB7SMjuHO9dQsbhwTbqtaq71sdnDMNVa
	 Ci+fKZ/UgnhChQ2TWHoCJVETYbu/cwnOavfGaziNrMmeCA4gMhdDSoHPCforzEKzdsYRs
	 1fAyaxcgExjwraf6dS+7NGq/WYh/Zbk82XBCUTSPEbJBketp4dCnVxVVsewBOzTSre8GK
	 pF+3f3xCKhsauXXOtLG0zVyOLoBeyoAMVbhBxVb1cOJgYG9UvCxuUjyQvZhz0GZIXag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A0441F0092B;
	Fri, 11 Dec 2026 05:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796968438;
	bh=NlzSZPKUv3PndtqjgN0CHv+yepOQbktFwc3XAj50aYY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=edRxVCINV6KmnJ1mp067dlzFiluRfUTpWv4JOC0n1MNQcrRuSd+p5BwEyQ9KPS13A
	 2xrbmg1MJIXKjCqPL+bsx4PVzT4G5FJiahlo0NMayijvZjBROgFJnfGLRJiDTROk/G
	 TGGZuZiv72JAkP6P943VnMy6f+eU25B4jQJpcVET+KGWbtFYuGEGbl10pYDuz+bTuS
	 4/4TaF60NRAEeYCcZpsxh6HJEVBbFQDMtOFL2duv0ueDWdczUEo9iMQsxwr8WBrf6R
	 mbM2GC2uSHPGeC9ICYAwti+Hihatu3GfsN1MCjcPHPD3q0NqkpLuO5sFgadHWHUC7L
	 VminMrkw3YFGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19AFF52527;
	Fri, 11 Dec 2026 05:53:57 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH 0/2] iio: adc: add NXP PCF8591 driver
Date: Fri, 11 Dec 2026 13:54:26 +0800
Message-Id: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AQAxA4atI15po4/8qYsEoaoHMIBJxd4Plt
 3jvAidWxUEZXGDlUKfL7EFhAGZs5kFQO2/giFNiIlRdcDV9nhSEByG1nBexybhJBHy0Wun1/IZ
 V/dvt7SRmey9w3w/h3LrkcgAAAA==
X-Change-ID: 20261211-iio-pcf8591-v1-1b2894c72a5e
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796968485; l=1757;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=LEhZL5EfPPUz1wrqrkIsTrNEaEcYDG2LkRBDFqfdHnQ=;
 b=kxbd7tK8WWrIJtQjTIrXtQmX8wH4/j1Y8S80tggToAXX9xriV5xaUK9kJWB8Veego7XFxOAh/
 8/xIJgeIYKzBOm7Ji0F3S/S4toRFHPhHc1rGTfOaXvfXy7pQnI4g0Ln
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

The NXP PCF8591 is an 8-bit A/D and D/A converter that has so far only
been supported by the hwmon subsystem. As Guenter pointed out, it is a
pure A/D converter with a single D/A output and belongs in IIO, so this
series adds an IIO driver and a devicetree binding for it. It replaces
the earlier hwmon conversion series.

The chip is still used on embedded boards to read simple analog sensors
(thermistors, light sensors, potentiometers), and its DAC output is
useful for setpoints and control signals.

Patch 1 adds the binding, documenting the optional vdd-supply and
vref-supply regulators.

Patch 2 adds the driver. It exposes the four single-ended inputs and the
four differential input pairs as voltage channels, together with the DAC
output, so the input mode does not need to be configured from
devicetree. The scale is reported when a vref-supply is provided.

I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
check.

The existing hwmon driver should be marked as deprecated and removed; I
can send that separately once this driver is accepted.

---
Miao Tianzhong (2):
      dt-bindings: iio: adc: add NXP PCF8591
      iio: adc: add NXP PCF8591 driver

 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   |  52 +++
 drivers/iio/adc/Kconfig                            |  10 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/pcf8591-adc.c                      | 357 +++++++++++++++++++++
 4 files changed, 420 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>


