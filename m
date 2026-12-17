Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514364;
	b=ycpXYp/DWpZTdVBaaQRTwFaWil1+ocbNq9gNd9GdkXE9V7MyOfhyxqmzFF6rOBR24rtm
	 pKy/X/6Y/I4DOyirC/Mj41+Gf2m5JOvaw/zYhMoUKTLdOC3VTyXF5Jnscj6NeMZAgzAB7
	 LSUFP56Wn4sctfjdn4D9Aqr6IInG6uQ7vnJXlobn7C8SiopYU8B6dhF8+IaYoT0wqME3n
	 2ezxDv/IswUIrHQk1kdmNj3GYADFJ2rH4RK5s5ZqHqE3pQFGrap1WJEC1ID+n7NQk/3k5
	 Zre7kzWUmWuL8GH0PkpRl6CwugvpuQZ6NwCHoncqNIakkYh5d1F3mbS7V/mIH7Y4JHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514364;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kDgJzPcxrn7J+jQEFxZYMA9J+dqt6/PpEIjfV/4VuXw=;
	b=j1/N5+rjSB4g2ayPKGGkDHfKw2Co9mhTaTyByfKOATp/sfijXTeUoyWPcIubzZfkBzAp
	 R7KcNp3YieQtW/HgszgZIcVrON6T5cXUVG70IMsE+MqkfredKIGdSQUSEj3MWZEoHp/gK
	 aqfs5PZYUQYG10btHcshfR7UnQGbBW4YVywQW4x/PeaVYUzX039JU5OV9p43jdlCOXpLH
	 8Qg3DqxIJ/MIlvY6f4Jhk2U+187zqj0TVZ9bWmsMQszPV13vjqNgtLxiPtVJ1cDdcw8nL
	 5doDmsupLNabvzR1BrtE9+2bNUFAlw7S4sx0mR/T9K7hjegZVjwJT9BRGFT+FgGHeZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljvGJLkq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B78606A32F;
	Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljvGJLkq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514364;
	b=3HkmiOOhZL/4liFqpO3vnuCGA8eiQpYOqzzvB8AE63aCe+/nMMpiUgghdac8jPtIpGw3
	 /xIvAVhNxfMcvbnQZcFvzaUFgJuuQ/7Ifwfg918hye1A1UVuDSMMM9AJuKbFStDTBgXFh
	 Tj336BI6j1rNpYSFRlXQPBfDAh70ciw/KlFwCraMf1LymMBegw7sBolvFjdapz/ZssKDb
	 U6/61NWDAsZSlamk3+r/7cEuvyletzfoVEcX9Dq9A/TsF2yM9uXH+CqYwEbfdsW9i81mq
	 ceZmvPD0Sz6PVe8EDnwA9NsfrPFlBORaWEzXOTAmlhYJ5K18cUaDiRGySw9xfxGX/iA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514364;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kDgJzPcxrn7J+jQEFxZYMA9J+dqt6/PpEIjfV/4VuXw=;
	b=e5CedmibhsS9MgjaQ6LgL4JlV+jqmEuI9DMmi4Kb3Yzq8hTT06Lz3gUV2FL1hHN1SbzE
	 +2cXX2YR0S5/SLULUzbYQfxEXw3H25gwiyLZOWVnb25wo+7ARMGIOz29S1+1Eg3/IPk0u
	 nHjrnSkUjf1Kg+NAvCR0H+P/Fx0Y6JuNUpTrfPa/7RhBkMfuuo6CumeGYcp0ToUlgO87N
	 aCMuxQerEdVB6j96lBLu81AqmF1CKm69Y1lwu7ctmfAEQyF5mQ+HNsSuUhDW5ABHaT6CP
	 YxZZhrt+q3NfZVxUhGPWRixw7u9uC1/mbYw6cKGe+HdLb07QpIFmxYZPQaVrIBv5jww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E43A1F01564;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514364;
	bh=kDgJzPcxrn7J+jQEFxZYMA9J+dqt6/PpEIjfV/4VuXw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ljvGJLkqnYCENOxrIbydaEjp7diYhZXdvuqd3cD25YbwBYohG7CX5KMtWJPKymCFy
	 UbEKJVNvMvGC8noKfNGI34ymcjp4RnSUSKsKUu0wWH+ApE3fQxYI5PIgWLKQa2TvjT
	 98ciOUzqyh3BXClsFWwx5qJkXcUDxe25VtfElKexF5dVwEFoM4ktIQUvabf2OmZ7t0
	 iBetVWHXByg19YfNDW7XSt/uI05WYsK0Mrx3ZMTJQnGtr03ZXGvlFFYTqoYwRtaNLd
	 w3hSxXmlVgvLER1ijqmt2WgQ8A87n/fKjR67qhOodK3Tdp8yxt0oPZZMS274vRpq5z
	 n2u5/CpYtrwKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FADC54CBA;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 15:30:58 +0200
Subject: [PATCH 1/4] dt-bindings: iio: accel: kionix,kx022a: allow SPI
 properties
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
Message-Id: <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
In-Reply-To: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matti Vaittinen <mazziesaccount@gmail.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514361; l=889;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=UvLWTy/AgBvtWHlWWWVfxG8QTYrY4bnQ0Id+J2NOGTc=;
 b=dLjLNKMMCOwmxOufWwdNdYJfBkQomuFlg5zJUfw2iVnIZF39os/KgPe648Ou5tTO0hURXahjZ
 TWXuIH17WlRDWmKfKSIp+ZmQkKoNAl5yn4/OTCfquiKAlBU4VMwbKre
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

The description says that the chip can be accessed using SPI, but
currently properties like spi-max-frequency will fail the check. Add
support for them.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
index f07c70e51c45..2e2b516c9e5f 100644
--- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
@@ -50,7 +50,10 @@ required:
   - reg
   - interrupts
 
-additionalProperties: false
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |

-- 
2.56.1


