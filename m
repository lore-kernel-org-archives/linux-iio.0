Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653040;
	b=RnYaWz8QGevPndV8umojYZwAVk1FjgG6aURWZrEPk2jlp6XAuPrkfV8SJZbKj2F5a8Oy
	 w9L86hCkSKA76ISaHccBayrxSDXsjgRD7RdRNr+yjJZ5UrbkyePmQmm1lRHLmvHaW4Y26
	 fWPoAK5yatN0rENEkJauP7h93S44h7xIGVPM+3aOysHMBkhF+URN7n8PR+h4Wisfndgcp
	 8kqrIKnXqWWw/PHuRDABLO3I/u+ri/GeKFanvbirEPjM3OyXbdJBRfkv8V4ur5bTqpL9s
	 T52MbFR2PbUu2jfi7ULxJWTK/0h574o1daLeuoRZIG2ec88cDz//uZo1uGtoI/cXdgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653040;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L7i+lS95blg/vTNH5rohg/9Hwh48LObFdyIEIlWDf0k=;
	b=4SIYJtkMySmAn8Bho2sq2AWBqoZzies79KpXRcSQvwkgdJsM86lhw96LqCNVjNJIBqaF
	 30kHvg5d4ZSlLWEvbWb5hQz02qejP8NSDKDTre0Z1KOGsgrBQXI4F0EyRXP+oS6shzs5A
	 pTQEi5slMtkV08heTq4QDev26YtRTxy9YRUzO7f8uPuAuOZCRDF/5x0XFy60V4O0f7sWj
	 y//ZrKylnOGB6TMW8UO0KaU83oysSDhpt0Vawf4SyXovAVI24gVy/mDzPjl8DS955W29c
	 2jJ7Hq44avDvj7WNVjq2lyU0B2B9CGoLfSdDy53DkJ9mI0+lGNesVi+7ZS539Yz+LDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mp/VNluM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07588606A324;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp/VNluM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653039;
	b=tQka/WwUvneN7ZGis3M6HURuMmMvEQw6SFCM98Sn3R9CPRsaC/3cppYazwU4mAeEq/5Q
	 5ISpVayxKYYSwt6mOl6V8pYfc3xwAYTq7Q2k+vhKOA7Y8Xd2pk46iJitbnaW59LdrfYQ7
	 4G6Y4iSf53D6MS/wTHmY0peSLFRm3MYKbXeh+lhLEt4jlmhoW9MEN6lfSqZ1z+VEYGrbe
	 5j+I1hdyVSZdUlb/HvR2MdvZCOcmwhEtz86YCkYMV3uUvCh1rXVBt0EIwr7IQU2mS5YC7
	 5ezEtgdadKCkjFpQhOnnnkQKPEjkwQTxS2yF1zltOfWxAtV+GlfFAy8GjDz2QHg8ksA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653039;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L7i+lS95blg/vTNH5rohg/9Hwh48LObFdyIEIlWDf0k=;
	b=P6e8A2t8vt3GKLTocvtfWbhR5koPDdL/FeSse9fPM/Hikr2cVcCYhR4Yg6lqx2tNxOos
	 tpSkMM+8333PUgQX2dg4nLk6g0KMsUk5KWHKjiIQThw1YUhnLZX57+LA2T/Z0gauWicwc
	 iSkZuoA8Pw1Rjids0KWv1K+ti2qY/0SRpnX6fU4zo5HTCax9rn7fkAzqb9pG27KXv8HLO
	 S/7TBPsJ4GQLQyCiK05DQAmI3hjBO9G4cyrVHMHesthif9Oz84kl/ah7hW28f0le70QX/
	 ZpFAGm4K2S/2aBka1bl8yta1vCRShGmczQUiBSyzu1yGh0QRVnBcdIYlG+L6hGYDrVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4DCD1F0093B;
	Mon,  7 Dec 2026 14:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653039;
	bh=L7i+lS95blg/vTNH5rohg/9Hwh48LObFdyIEIlWDf0k=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Mp/VNluMNp7ITN35dhPv+3I3YQ631RgJ/+6SIjiSTwCrA+itcQH6AfKLw6jqhB36E
	 ddVF0PeLO4I18nDGhGXpZVNTwqlFxEG8nF5q7Q57YtZKXnyQ4S5t+9Mk13HHdKc+2p
	 Kljf5P+SxpBjo7vi19E92271fQxQiVhtofDdXaDsg8PzgCe7oeTI0jkzF0JeAfkFdJ
	 o1KvNVnHiQwb3uB1//lrpS2QM2prBCxWZyhnSWUCduSzjDuTiGH1fPYczNtPmzPlRr
	 PYIITi6zPM06uiNqaNYShfkhqsuVDafZtb2cZVvt+GFVX32wAYgy8xIpqGo7akurDs
	 7s3QQfxXgfvoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6502F50D66;
	Mon,  7 Dec 2026 14:17:18 +0000 (UTC)
From: Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org>
Subject: [PATCH 0/6] iio: magnetometer: add ICT-1531x driver
Date: Mon, 07 Dec 2026 15:17:08 +0100
Message-Id: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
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
X-B4-Tracking: v=1; b=H4sIAOW/FmsC/yXMywqEMAxA0V+RrA2Y+oL5FXHRxqgRfNCqCOK/2
 5lZnsW9NwTxKgE+yQ1eTg26LhGUJsCjXQZB7aLBZKYiohpVV5ztgMo7lTldaGxRcOVcaYkhZpu
 XXq/fsmn/DoebhPfvB57nBeks3l90AAAA
X-Change-ID: 20261117-iio-mag-ict1531x-2a44c6bb5a1c
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aurelie Fontaine <aurelie.fontaine@tdk.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653037; l=1885;
 i=aurelie.fontaine@tdk.com; s=20261207; h=from:subject:message-id;
 bh=Qwv4SyfCW356GGn1gxRBapOY31u19hwymXQIsNBIZpQ=;
 b=OYiLU75vq3GvL4o29Z3gSmkYyPQI6j91fqi53YOjnlGMcm6pnkwi0rdar/C0j8tT+X3rL/79Q
 ehkaszUGZ6qCqdEqjGUA64XhInc5lFen2dwZzBO8yOt+SXmeGmTrr+p
X-Developer-Key: i=aurelie.fontaine@tdk.com; a=ed25519;
 pk=pv0WyxZm5hYkO8AL1UtIgOYL7E6rg8MOBfqHD+5ItyM=
X-Endpoint-Received: by B4 Relay for aurelie.fontaine@tdk.com/20261207 with
 auth_id=1776
X-Original-From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Reply-To: aurelie.fontaine@tdk.com

This series adds an IIO driver for the TDK-Invensense ICT-15312 and
ICT-15318 3-axis magnetometer, connected over I2C, with device tree
binding and documentation.

The device exposes raw X/Y/Z magnetic field readings and supports
configurable output mode. The driver uses the standard IIO magnetometer
channels and the triggered buffer for sampling.

Patches:
	dt-bindings: iio: magnetometer: add TDK-Invensense ICT-1531x
	iio: magnetometer: add ICT-1531x driver
	iio: magnetometer: ict1531x: :add pulsed mode and sampling
frequency attribute
	iio: magnetometer: add PM suspend
	Documentation: ABI: testing: add ICT-1531x sysfs attribute for
magnetic reset
	iio: magnetometer: ict1531x: add magnetic reset

Testing:
- Tested on i.MX 93 QSB board with the chip on I2C bus reading values.

Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
---
Aurelie Fontaine (6):
      dt-bindings: iio: magnetometer: add TDK-Invensense ICT-1531x
      iio: magnetometer: add ICT-1531x driver
      iio: magnetometer: ict1531x: :add pulsed mode and sampling frequency  attribute
      iio: magnetometer: add PM suspend
      Documentation: ABI: testing: add ICT-1531x sysfs attribute for magnetic reset
      iio: magnetometer: ict1531x: add magnetic reset

 Documentation/ABI/testing/sysfs-bus-iio-ict1531x   |  11 +
 .../iio/magnetometer/invensense,ict15318.yaml      |  58 ++
 MAINTAINERS                                        |   9 +
 drivers/iio/magnetometer/Kconfig                   |  16 +
 drivers/iio/magnetometer/Makefile                  |   2 +
 drivers/iio/magnetometer/ict1531x.c                | 654 +++++++++++++++++++++
 6 files changed, 750 insertions(+)
---
base-commit: 94921bc9eb214f838481faa847cda5c42e486013
change-id: 20261117-iio-mag-ict1531x-2a44c6bb5a1c

Best regards,
--  
Aurelie Fontaine <aurelie.fontaine@tdk.com>


