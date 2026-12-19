Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690282;
	b=JAiOz60nyHstyD4urvPLdRTT5jPca+WavXbhtsd96dm4BnmcPTUe+dZqvw4XJoSwb7ji
	 ShqOPRvNufgaczJGpZm82azMTsEaKtR1RHACFp3QTKtaYWC4Vg8YYCGX4SDQSIVhfjN5D
	 nrNgdbbcxkTmKXuW5dyWVIiws75Zp1BAPRF9xUFSrZxWviFoAH1dll0eTe7nUOPUz//kW
	 yh8s19FgVQRVEwcmhVJWJaz4XJ4xdlAOlK083GoPdlKyLxiF0kV/x1F2yrqvhrfdAJAxq
	 5u7jYXxEvCVwrodjSByJmtNYAH52XmeeratjPBoWQDVFY74i1o0pwDc2QX+u4QEH5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690282;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E+Uehem6JfifJERd11ffjWAxyRgNbe3VYaOTfCR7Vss=;
	b=hyNJBmJQ7KTnesUwyN33chw5RgcU22vZdbjKXrqLNtsKf+dkUajiyWi5okHHsVu/EhwF
	 vz4nfcegz4D5HqXVWCFCIGC4oXNyDdrRtPeA7Xg3B12d3Mlk4aR5FN5Mbid7JtLH6cRbv
	 U0OMsKv6f01emTqebk+YbG6Rh5Tpk1cRXzavOjcgGF/QWw4ZiNBzf4Nb1Qc/M/gjNcpW2
	 YolrqhD+kBH4fBd8fQ5e8sBROC0VfE2uahh0QURdHthled8peEbwr1Oz3xRXq9Ax3pCJx
	 3S5+TPHYXULaYCi81CmHcPY/bcswv1lZVo72+TpYZMI1C3mBO5bw2RUPVYsniVYDPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHVDdBGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D24F606A32F;
	Sat, 19 Dec 2026 14:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHVDdBGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8921F000D9;
	Sat, 19 Dec 2026 14:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690282;
	bh=E+Uehem6JfifJERd11ffjWAxyRgNbe3VYaOTfCR7Vss=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dHVDdBGfM58RAysKpAHSPyNoeVo/AVJitAeCC2aW3wLVJTTOE5YzdY1TIJSXrdWTS
	 1xZCREq501/H6Mb6f0iQO/srjJ+0Gjk+4OZAVXxGh1VNXBcUOSVjF56GBws1DpkNi5
	 YA+b3lSC9MwUhutR3fLBW2D8f9Kg4EePYFz45c4pruoOUDI0+zkQ/sLVKb69jGKYBy
	 8h8Ses1p98g2aaBFABJni8WxG6/eofafJ33Mg+5o164wp5WyEmYf+adMHGGASCj4Qr
	 zq+PrgGjfUadBGKY2kCFt5UTppzzeeBg5xgIrWDO74cOGWhSpTYNNchf1nA3gOXTUr
	 Fo+IFLZv+U4VQ==
Message-ID: <c2fcf4f2-173c-4ec7-8a3c-04f33c3e4af6@kernel.org>
Date: Sat, 19 Dec 2026 15:24:37 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
References: <20261208040902.66513-1-me@jakkapong.dev>
 <20261208040902.66513-2-me@jakkapong.dev>
 <20261218-massive-inchworm-of-tact-f5dc1b@quoll>
 <DNOI4RB3O53K.28EI8JAQ96TMM@jakkapong.dev>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <DNOI4RB3O53K.28EI8JAQ96TMM@jakkapong.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 19/12/2026 07:39, Jakkapong Saksrisuwan wrote:
> On Fri Dec 18, 2026 at 1:58 PM +07, Krzysztof Kozlowski wrote:
>> On Tue, Dec 08, 2026 at 11:09:00AM +0700, Jakkapong Saksrisuwan wrote:
>>> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
>>> ADCs with 4 and 8 input channels.
>>>
>>> No fallback fits: the MCP3204 and MCP3208 return unsigned data, and the
>>> MCP3301 has a single channel and no command input. An MCP3302 fallback
>>> for the MCP3304 would expose only four of its eight channels.
>>
>> So a subset thus exactly the meaning of fallback compatible, no?
> 
> I'm not sure if I'm interpreting this correctly.
> Are you suggesting that the driver that expose 4 of 8 is consider
> fallback compatible? 

If driver when bound via other compatible works correctly with only 4
channels, that is exactly the meaning of subset/superset of compatibility.

Best regards,
Krzysztof
