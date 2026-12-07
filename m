Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653042;
	b=5c7MUBWHomOjNV/x9UH/msZoSP+TX2HZvMMQGEPvNd/rb45OO7b9Co9QehEw5K18Wf/8
	 w/w4QMN4/W8L1hJt8rsLI2evBibynAsTqO7ThnMep4bW1pvtFnBMlCl/8PKvIlrSafuDs
	 57oBo+6ljkwYQSfs4WvwILQesr43N8iZMAROpHKlidfBj/HGRo2yflGRE3R9S6gXJHppm
	 Y5LcH9dy6MZz/x7w700Fp+zslBJSP+U8jxVidLcx6jGo/hj2lleKK6ClWncnsqOMpAPGz
	 Cc78O40hQya3cY+SOCB1rBWKCP/1sBwrp3OEV1/1gEWKrqXn6oFImZMi42VTdhzHFgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653042;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jkRa7Bvjkmg1ltPUJY2+zfaSDJfvggdQ9cu+Jn8VGBs=;
	b=1QvtOdo4etUiFfwlBkhwj1HEIwSQ6qHBu5hOWGXuzaIjeQ6QkGmYCRm6jt/BD5gzUkDR
	 2heXbdKcI3wOdUeGX+XOxI8av24Hoj/PhjXdRgaNcgYjB6NOqi0LD/BGVw9PcyCh5mDma
	 Wso/V9YXo9gfeb5DAHUTVTuxfYUoBdxEjvneaVQ4gV9iG8EbNweF192K4ReA//7k6VvH8
	 YdZk5LHLIYmmOwTpT84KmUMngEsLaJc4XL3mPSTuL7aS7Mm6EOz7So3g+x2onaAEKGCPD
	 z1hy6mflCMwLmIUojpntWnEOaTQBaxstDBgo/1kSarCABPvDEDPnBRkFaK5TnQWD4sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ2nbK9L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FC3606A6A6;
	Mon,  7 Dec 2026 14:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ2nbK9L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653041;
	b=mkfD40Q00jR45g6y2A43fvuzxSNX1QGJ78n6p1ExDLsQ/c9sflwDXX6Byjci2jAknxtT
	 3WxL6UUY3ypv6kxGr8J7KL4/JsaFH6H8sOGY1dQTcOOQr9NRDQRt30nMw3SBa9y90qTFj
	 +a79NB/imnB7V+IJ6m6KXOxhC/iNx1lx+s83FW7pV0gwIGFlXfC5Uaq7TPjrzYQE6yMRP
	 vQJioKkWcZK0b//vu5lNiFa77q1hBPK9vspuXZloVP1uBWGZfQ+AYAuFxKmoce/P/Tc6V
	 Tp3Heut/Rft+ybOROYvHeEAxdCnWv1Mw89nqw9DwrpmWLL70y9jqrgQhTFfI6UDrLrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653041;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jkRa7Bvjkmg1ltPUJY2+zfaSDJfvggdQ9cu+Jn8VGBs=;
	b=jqV5/a9lXiINAcsEmTUc9nXoXACAK2xscaG26iz/mgLCXWIBv6h+EIVZELpAF27RWSOB
	 Wrcxd3mjkiEE9t7/a81wrZCRrY5/qXxZDqlgSfZCM/AGzk5Xd9xv721l6uxHlfmVJFbav
	 mhv8aPF4jmvgk16I2ajCbGxalLoDlBCGcKWR+vryp1oBjINVlOfjGn+5inQ7Ey8VY+uPw
	 FoQDYnYLgY7RV7NfEEVymbDVEaa8Sgc1bKsn4QS2i/iV+aIQJqi4/1cqYt3ArKv5+wT+Q
	 vZmtTeGrQ0sTVBenGlfcnpYa+kmItBhFhEL09KsxeUGjG/Vxrc4Ru+05ZjjsJf/LkVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB1A21F00A1D;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653041;
	bh=jkRa7Bvjkmg1ltPUJY2+zfaSDJfvggdQ9cu+Jn8VGBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NZ2nbK9Lyzerv1uZKKn7unr615OjkzZhTkCDjqlNZn4nC+DB0EY1oOUtkq4wwzipZ
	 12LDXWKzsfS3xKJ0Fhmc6NfZRhK6dCGw7j2HcksmbTR7zaZAKFDLCpikVTyDPbwC1F
	 8IgPCsqf55AL7Hi5MhYa3kFJ5BrfJJBmTJpOyGND+FbYL8UXB7VUBKGV4Gz0Cmv/cO
	 CIxEHWLWiKoW2v6dQD3jx9mFDchxBel6rWzzgAMhCltgW6BLG/1KCFtRskZwmJhK3q
	 O96sEMz6CD9S5MNqyHzufLIj/6SDyeap5ZRbHLQki6TR4kCyIqSaD6DjsaI1SDT0NF
	 s7GOE07XBu5Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4210150D86;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
From: Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org>
Date: Mon, 07 Dec 2026 15:17:13 +0100
Subject: [PATCH 5/6] Documentation: ABI: testing: add ICT-1531x sysfs
 attribute for magnetic reset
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
Message-Id: <20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aurelie Fontaine <aurelie.fontaine@tdk.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653037; l=1131;
 i=aurelie.fontaine@tdk.com; s=20261207; h=from:subject:message-id;
 bh=PacuGLByeEVxHvtfFSkmBpg1LhVZUbtfi9U08+rSddI=;
 b=FTIhC7S7tmsMlEjBoGSXfFtbBc/e8KSYnT6mu0MJgBt2tENY4eM4YUBTjN1ThJ+yBRmBcRot0
 NaYWHhb/oNlDwAad+2F9Wjad0YHHcbKkMsnBHrRUvZs/f7inqr9Lzpq
X-Developer-Key: i=aurelie.fontaine@tdk.com; a=ed25519;
 pk=pv0WyxZm5hYkO8AL1UtIgOYL7E6rg8MOBfqHD+5ItyM=
X-Endpoint-Received: by B4 Relay for aurelie.fontaine@tdk.com/20261207 with
 auth_id=1776
X-Original-From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Reply-To: aurelie.fontaine@tdk.com
Content-Transfer-Encoding: 7bit

From: Aurelie Fontaine <aurelie.fontaine@tdk.com>

Add file documenting the TDK Invensense ICT-1531x non-standard api
named magnetic_reset to trigger a magnetic reset of the sensor.

Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
---
 Documentation/ABI/testing/sysfs-bus-iio-ict1531x | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio-ict1531x b/Documentation/ABI/testing/sysfs-bus-iio-ict1531x
new file mode 100644
index 000000000000..d70d15d5e365
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-iio-ict1531x
@@ -0,0 +1,11 @@
+What:		/sys/bus/iio/devices/iio:deviceX/magnetic_reset
+KernelVersion:	6.18
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Magnetometer power mode. Setting this attribute will set the
+		requested power mode to trigger a magnetic reset of the TMR
+		sensor with a pulsed current.
+		This mode should be used to get the output data which is
+		within the datasheet's characteristics at power on and
+		if FSR is exceeded. This mode should not be set over
+		+/-1.2 mT in-situ environmental magnetic field.
\ No newline at end of file

-- 
2.34.1


