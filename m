Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779736;
	b=vlj27s6JprejznAYdlsDFd019ENMkqNQ8iauQLEobCKKEqZOgPxP3a7X0f4H6+QJImL/
	 X+jaayURZSoNhFW83DKP+h6EQDhZ87CBQtaZRW4PNaZnpoBHX6euVT6RuT4zNhvvbtlRf
	 8ZPaVANEPO2ic1QO37uj+7essgZAsRnXrh3wdMuoM0ITOdAWNIYlY/zS6fdbyYOz1hq/O
	 In7yGKozgbT/4wwxC37jkvmWngfQBoZ2ch38Ky/9DorWr4jg3n8htuvVrbJolR9pEbOdk
	 Slt+80YJF7Fwda25i6H7CvfizbjAv+7ubwXm/Iep04EeVpCIGVW5m79wUGLmx2HOB5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779736;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=zRLjQqktjZ6Kzr1d60QFDsKXxakm02BhbMWd8CvQFXM=;
	b=X7LiTlJx1rUqNfp2zs3vTJYcLoD9SjFG2RnMeENwpcGbD5ux3c6XQYKPp3aObhyJTbut
	 HTPHsToYmv7Ip5wAP/cVa/jQkoB9S2M69y//zb4K7odqTVPwBGnfP+m8lRFUeDpQ9hRMb
	 5K9T8Ilkzcqztn0ufm9XTKXDIPsf8aOTPaxj/f3PlqKm58+8vt03Q4s7O3fTGPOXT7IZD
	 MCt+hQRms/BYveHpo/6tT12ilHw4A8JyyME0GdD+AEhtExROrkxoqzypPao5Mgv6Xz/nJ
	 ALyQJ9YFLx2qy9fT9adLrgaBeR0DoHUYpREEc+mxSjgEreEbASXThu0TFHMshnxaYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="m3dh/nw0";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454EE606A31D;
	Wed,  9 Dec 2026 01:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m3dh/nw0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796779732;
	bh=zRLjQqktjZ6Kzr1d60QFDsKXxakm02BhbMWd8CvQFXM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m3dh/nw05vzawHpjjtDHvbTR8C+6s72pFLTaeIWwuoGbOpjv4Bbgiv8rEJfySFGYR
	 KV+IAGBVFJ7Mm2S/wEi5tNifMtLlXMyCw0PaRh1AtAmdO8hz4fi0CTxFt2dOaQqtc1
	 K/LJPmsnP1HKRUha2PK9zD2ArV0fhmD9KShSH2wUvCbLKmQ7ej/X72tyJRMRxICR4T
	 B7vwR3pp5abBCZGq4Bd3BG6gHkKiF+CSqDv/imqXZSQI1kh4+AO/5r6H4zOxHpqpsT
	 6qunHyqiLJRqCo5Q291yNUzCEgr/uNTJtrvmn5nv3CuEie9FaaaO6HCaqKsrpUAPSV
	 5ItPSuJ4hbm4A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E7F1D607C3;
	Wed,  9 Dec 2026 09:28:50 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Arnd Bergmann <arnd@arndb.de>, 
 Jonathan Cameron <jic23@kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 linux-iio@vger.kernel.org
In-Reply-To: <20261021-ast27xx-adc-dts-syscon-v4-1-4fab164f10b4@aspeedtech.com>
References: <20261021-ast27xx-adc-dts-syscon-v4-1-4fab164f10b4@aspeedtech.com>
Subject: Re: [PATCH v4] arm64: dts: aspeed: Add syscon phandle to AST2700
 ADC nodes
Message-Id: <179677973089.481200.2235095180225965931.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:58:50 +1030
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
X-Mailer: b4 0.16.0

On Wed, 21 Oct 2026 10:09:39 +0800, Billy Tsai wrote:
> Point the ADC nodes at their own syscon1 so the driver can correctly
> locate the reference-voltage trimming data on AST2700, where syscon0
> and syscon1 share the same device-tree node name and would otherwise
> resolve to the wrong SCU.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

