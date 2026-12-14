Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236157;
	b=UObu7X5XVnUqcqCplR9MTclZGGNBGMEXNZZc84z5zEaSwtXbmYm1Qqf4ZfnXGOyckbt5
	 pjGxDp82Gn1Fcxq5M9sg6+FyMIye8e4iAYMAP+XcIIGAKh0HyU8GWk8dkOB7tnIAphHGc
	 yJ6UJUWtMZoDDxQqi/VIPBTrKV1qYuR8GPbbzz+30ifRbr09T1o2jO1BtHbMN4hAlgp7q
	 EMjEREYY096i+XkRsIv9p1uLr4D6dovDuos13fspQH78sIdkCFgzs9lG5FyoAJzbp82Rw
	 2aN1ddjvmg/6iG6OH1AtrWXcn3TPyHn+jZveXWmf82/LmnSXHZF+ryKTnUcvdjCKDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236157;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oMXgDC8BQnwOFvmWMQ8i3Ez7Vl8ZeQuNtXeL/O2taYc=;
	b=FN5mF0Ep3d9J2+QF9sS1vCoW7n/3DBd2iR4aW1pmcOL/ac6G0/9fESHQ1P3WkPH+5a+w
	 VggpPKNvgXx3vPPCnzQY2Bez9ZRy7kvBpJU3hmamAAYouiS4Pgg7aETJQ7inOBt2ay6cA
	 soTXjiJu8rGrmC/MjPhiqx2IUaJaCXA4MMAz8mtIeV+qK12sBWeij5sqzz1FwCKE4WS0y
	 85RdpwmikOLhOz4YVWqnqVF7Vf4ZxPRoXM9/+PhVBi+1laBEokZGWu+QY6APx41QnG35m
	 I23M9JtF9jGA9cXMOl4mBalZfoxUp6rrzWxzdOv8Ke85Z5oPdohyGL8mKt1GcBLkQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="xYoJeL/y";
	arc=none smtp.remote-ip=91.218.175.178
Received: from mta0.migadu.com (out-178.mta0.migadu.com [91.218.175.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A754606A329
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A754606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xYoJeL/y
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PbCweScgMAhOGzq5nZDJRyVzxDvDO0wQla/INANU9nw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236154; v=1; x=1797840954;
 b=xYoJeL/ykky6pmX2U97CKxAM/3W1upup2+gK2zVjtVGRadWOzUmegkxOpoiIFj5k+5D5NI57
 KgdYnJwgHg1vWtQ+0UjRY13SpnKfNCaI3dgbbQKcRQz2HP8T1yZ0U5lZHltXi9kZEyoFJY6r969
 SQD3XoPCRpfS9niS6Q17ju20=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4758f84e0216660f;
	Mon, 14 Dec 2026 08:15:54 +0000
X-Mizu-Trace-ID: 4758f84e0216660f
X-Migadu-Flow: FLOW_OUT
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
Subject: Re: [PATCH 1/2] dt-bindings: iio: accel: add the Bosch BMA530 and
 BMA580
From: Siratul Islam <siratul.islam@linux.dev>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-b4-bma530-v1-1-4fc743693cef@gmail.com>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-1-4fc743693cef@gmail.com>
Date: Mon, 14 Dec 2026 14:15:42 +0600
Message-Id: <179723614277.1816.14724705363996955150.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797236145; l=474;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=PbCweScgMAhOGzq5nZDJRyVzxDvDO0wQla/INANU9nw=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QFer0Cv64ceW1374Qmck0ne3Pj22VOqFnP72zS0BDWiBi5ZpjHomX2uP0dT1Vh4Gu2hjB1E5ATB
 SbR1hPohEPwo=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The BMA5 family with BMA530/BMA580 are 16-bit triaxial accelerometers
> with I2C, I3C and SPI interfaces.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
The MAINTAINERS entry for this file should be included in this commit.
>
...
> +
> +  vdd-supply: true
> +
> +  mount-matrix:
> +    description: an optional 3x3 mounting rotation matrix.
> +
> +required:
> +  - compatible
> +  - reg
vdd-supply should be required.

-- 
Best regards,
Sirat

