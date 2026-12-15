Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797293773;
	b=NDnlTKo07uFEvLbHDqIKw+XTaFWLU0/8quQzUc5wMAih3RYnHpQA0zlwTiTok+AaurL+
	 FwYOxt1f3OS+jQ0DCa0NO6NPwUe2p4JHSjQAuUW+vlIZcyn+YTnYSw5cutTwNM+oMXcGV
	 4oSW6HZjdVcWaao2tXh7SUDHK/7g/zkZhAx+2FJ+oAq05vl3kBR2pprIS557Gk1oXJXLr
	 EqPu6uwzA/2mNvjaJ5TUg+eZUhuMBCxnz7u5s6OG+DGy6qGr28W7zK3XH5nIE5SM5ZS44
	 fkKgRQ1FoV4A7ofpWSAzSFYfheo7iovn9yZ5iIn3ldrrJyGXIFey0WSw5yE2of9QwwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293773;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/ErucPVs7nm/r7ZGi4BDa2b2vCxLP4qH/UUHkErKEAI=;
	b=ppf60e+SgZUc0XWmZta6ntJ4lLJ4wm9UfEMfzVcgz4S/rlcEM8/6/4JbK6wFkGuZ/VvR
	 jCRb3t9YPiFaUSvhkzRntHwobCP1DwovflZp4zQPpJ++htNpWvq0Lpo5SGSLmqS0dlkG0
	 EroTBSkJwGcGLkEhKJQ78gTgWdBNK9XbSHDrOO0IRMiHRbAmfL3YBDg/zrR5Lr1/O9JXi
	 uq47tNPe6ZuOlcbGbuQexfPzZHOA94evEgmc6Wra2ufcNUVmZv7JVdxUuGBsb22vPSt8U
	 tNPE0fr3FblmOgGz1s34H5dt4dIE7v7No14US0fCZLrCiP96X3y3ht9GfdJyqGNdw1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RolQlR7h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB51606A31D;
	Tue, 15 Dec 2026 00:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RolQlR7h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293772;
	b=eMXoQ6d2D+aYrYGMALRq9pE/ILMjtsP7JhwGyIrpaHCmX+nOBToO4XMAD6iRZRmOhZxk
	 5PypwpWsTbxxDwuZCVh9Bw0mIDJ3lJwfe4XbWU5D0kNSxNx0BkX/p6RjJhVRr5b/ZP1dd
	 8HCobt0MQhjLu/SvLzs0R8lXi0ZPj8lrAzkuVWtpZJUhpUobcBZvs6oHhvY36PY+YC8I6
	 bwra5TCVrIvSjaA0L6DGgQQLOA83R3va6NWUY2VzSBZ9N/G1U+GZ3erLSnzHvFSmSw4Bh
	 bz4T9/bPHawTl9eC6R6/iZIm7YRfDzNXviNsY19J5XQFB1em8teJZOTJlTJCMZDwkfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293772;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/ErucPVs7nm/r7ZGi4BDa2b2vCxLP4qH/UUHkErKEAI=;
	b=NNlQoLb7kBEFf98qy2Id2puVPlrAYQRwMSSNeaDurzqWGmlJtulIdt8Jc6gselG0Y0I/
	 vGFl7NynczhBkrco2x3/JRE+jjfj1eHX+vwMmkOKkgy+Xe2pFoiewK/IFDddcPWKL0p+X
	 nXibuz8mObKp7gUWW9jldgTHwp3ShDxXsFYHYSSogq6VngQUaxuyl0FtDYErgsB9nIF+5
	 1OwYLQSBuQG7JL91ggryeg19zQ1N/Dvd1VyaSrIPFB6qFFkPVfSclGK/MJZonO09bedKn
	 yQBofcWn6ORUXWuVIMIH1/Q8oZk4jPcXwkjvMzDn4GGuHkgAyuMZjo6KYF+tczKzlAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 363F51F00936;
	Tue, 15 Dec 2026 00:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293772;
	bh=/ErucPVs7nm/r7ZGi4BDa2b2vCxLP4qH/UUHkErKEAI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RolQlR7hwM5GBNwuQtpFk3omhvxYKj+vzQiFY0OfFmLnq/yEA4BAVvrKvOMAKDsJb
	 DuagSxjhjAplp2HvDQI8+XpDa2oGJsGmfh7zwHSeljs9XELIX49Jy+pzyrPgXCQjko
	 dsVZHJq82wH6cAQZvuOlUQtB8T8wrqlGxMW502erdj9IL2Z4mpJTODUBf8trSxwq6P
	 DSytPQO1YrklGERaCq9hivFpeVLaVdkDofIyezA6rHLUjyeTnxDoADtFrsNWwBCjXC
	 422ceIk/2eVG+XuAo4goGf9uF7uFn/uBONW20HAkAvTn+WcR3XsfPhvlc570MDANyc
	 kM5dU/8Kf2RJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D41053E41;
	Tue, 15 Dec 2026 00:16:11 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
Date: Mon, 14 Dec 2026 19:15:49 -0500
Message-Id: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Nyw6CMBBFf4V0bbUvHrryPwyLaRnKJEJNS4iG8
 O8W4sLlSe49Z2UJI2Fit2JlERdKFKYM6lQwN8DkkVOXmSmhKqlEw63hdoRSCw5O1aYroSlFw/L
 +FbGn9+F6tJktJOQ2wuSG3UAULnPwEf0+HijNIX6O7iL3yy8h9V9ikVxw07va6OqqHfZ3PwI9z
 y6MrN227QuhU+69vwAAAA==
X-Change-ID: 20261208-b4-bma530-ac274d5a8508
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293771; l=2557;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=oBqUPgNDqodlKB8pywS/ELubl60Naa/BqzsY9cJe1zs=;
 b=i4mKLBY+Q9ef98XSQAUnuvQyYbe9g+367iVHnXU5RO5TFGW2mQvwyx4zqbz20uTHw9cQU92hr
 xy1+09hcQ/TCdgM64CBovIrOv0tJyvl9L9Cit2Plc2/Hig44Fe+JOYJ
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com

Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
accelerometer. The driver currently supports acceleration, temperature,
a mount matrix, and selectable range and output data rate via direct
reads.

I considered implementing BMA5 in one of the other existing drivers but
none of them seemed a good fit. BMA400 samples are 12-bit and the data
and configuration registers differ (BMA5 samples are 16-bit).
BMA5 also suspends through a separate command register.

BMA088's accelerometer is closest but the data, configuration, and
power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).

Folding BMA5 into one of the existing drivers would need separate read,
configuration, and power paths, which wouldn't share much with the
existing code.

Feature tested on a Motorola Moto Pad 2026 (XT2575) with BMA530 via
iio-sensor-proxy and screen rotation.

LLM was used to draft the initial version of the driver which was later
cross-checked against datasheets, and for testing on-device.

---
Changes in v2:
- Split MAINTAINERS entry to correct commits (Siratul)
- Require vdd-supply in dt binding (Siratul)
- Remove 0xc0 which was only present on the Moto Pad (2026) for
  an unknown reason. It is no longer required because chip_id read
  is now a dev_info() instead of dev_err_probe() so the probe fails
  gracefully. (Siratul)
- Annotated magic sleep numbers based on datasheet; adds
  Datasheet: tag into driver file. (Siratul)
- Placed mutexes in more sensible locations, extract to helpers
  to avoid deep indentation. (Siratul)
- Handle resuming by restoring configuration (Sashiko)
- Assorted style fixes (IWYU, reverse xmas, etc.) (Siratul, Sashiko)
- Revised cover letter and commit messages. (Andy, Siratul)
- Link to v1: https://lore.kernel.org/r/20261213-b4-bma530-v1-0-4fc743693cef@gmail.com

---
Haipeng Lin (2):
      dt-bindings: iio: accel: add the Bosch BMA530 and BMA580
      iio: accel: add a driver for the Bosch BMA530 and BMA580

 .../bindings/iio/accel/bosch,bma530.yaml           |  66 +++
 MAINTAINERS                                        |   7 +
 drivers/iio/accel/Kconfig                          |  11 +
 drivers/iio/accel/Makefile                         |   1 +
 drivers/iio/accel/bma530.c                         | 589 +++++++++++++++++++++
 5 files changed, 674 insertions(+)
---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
change-id: 20261208-b4-bma530-ac274d5a8508

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


