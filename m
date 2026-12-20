Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793089;
	b=dr/aXcLNHskK0gLTIL+D7WlKynLCATvO4Q/5TMmXMt3qJHp37g/80ByfcZnUXWFW5c/q
	 I4bb0sa3DUAcZ2v+LtekG2Qjpn2dpdrgTp3N+9L2ryQFxvGtlrEkwCWIu39iGEg/2RjjD
	 5wFpXYJV6UFzwJtefA4RZ52njT2LMpi12DS5JBZJfoM5Sdge0XlaZbfL1WYwv4DD/xf78
	 r2QtdQMhaSTqqMlgH1WrJM0LRZpov12YKGvieDizLoFnAMx0gm4GP6OQrd4PEmm8Oo76X
	 SjMw6NpmQfJ0oD7XZVBaHB5YPc+bBxJvLVgiORurAXk1p3M6zwnkSMlob3qxuF6D0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uDjR/LEIMYyfVNQ7xRYpQykb9owd2z0dgya6ahUSqJE=;
	b=XJsvxPFS+PdS5+y8aYM935xBJbLBp1oWh8f9ZPDYvgptoVrkkMjEy0T8bWplCahCje7R
	 vIJ6yGloVna/hasmNwoJqkOGMbnNLOsIS20koQs3iuEx1clYSko7QBxDzakPVhSZVmlz+
	 pRou4d/YxsT6dDjirJjMDDr8Cv0NWnxQlQa1w5YIKTB7+Np3um4yO/U7RXwhgUzEXVVPL
	 4Cd8UI+1EFRRji37ZTbf9CJm6gdNs6WUmXFIXXsp0qbcDVxb4m+yNuOfvguDEPkbdpDB3
	 wTNT1hcE9088Yaprm+inqFYNPBWNr85VeVvt606SDQGG9qBckhHcTxRnynM/mC+rjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE63Tc5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76260606A335;
	Sun, 20 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE63Tc5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9291F000DE;
	Sun, 20 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793089;
	bh=uDjR/LEIMYyfVNQ7xRYpQykb9owd2z0dgya6ahUSqJE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NE63Tc5V96fuErsqpDdUPdLqTcxgJIxsnVpgMRFNOEhKrl68aZknxHnY6KybXgd5K
	 4Ny6E90fRPl7Nn4kTmip8NkBjSpBzN6MOx9+Cenq7u2oPEehCjnPDEi0H/ep5QG66M
	 LbhQw2GySSp+OsBkyYT2Cwru1w+ilOljYjOiU/bUEOLhXLQ5/Qq0gV7AKt88Mq1w+M
	 IkVm4IDemHY5i3frVbSyQA/fUtPKRUeXFfRS80+xgdHyeT1RX817u/HacnyASt9xTY
	 9BYoaT/3P57HrgGsLCIhcmkdxPyd2U+fYkzpDoI64de14eZeWgD7MLtkYbDf1IW8H1
	 uK87VWEDF6Etg==
Date: Sun, 20 Dec 2026 19:58:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: andy@kernel.org, devicetree@vger.kernel.org, linux-iio@vger.kernel.org, 
	conor+dt@kernel.org, nuno.sa@analog.com, dlechner@baylibre.com, jic23@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
Message-ID: <20261220-dramatic-economic-coua-77486e@quoll>
References: <20261219095752.9193-1-me@jakkapong.dev>
 <20261219095752.9193-2-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219095752.9193-2-me@jakkapong.dev>


On Sat, 19 Dec 2026 16:57:50 +0700, Jakkapong Saksrisuwan wrote:
> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
> ADCs with 4 and 8 input channels.
> 
> The first four channels of the MCP3304 are addressed and read like those
> of the MCP3302, so it falls back to it. The MCP3302 has no fallback: the
> MCP3204 and MCP3208 return unsigned data, and the MCP3301 has a single
> channel and no command input.
> 
> Datasheet: https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
> ---
> 
> Notes:
>     The MCP3302 and MCP3304 share the binding file's existing channel
>     configuration (DS21697F Tables 6-1/6-2), so only the compatible list
>     changes.
> 
>     v3: the MCP3304 falls back to microchip,mcp3302 (Krzysztof).
> 
>     AI assistance: Qwen extracted text from the datasheet, cross-checked the
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




