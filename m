Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390797;
	b=RWlEKU/Sf6VHflbC2y5EgevWaf5Lkk8UdxB8TVfLIIEb2dORQ4xc75daDoSWxhftEdTL
	 K7sairMWFS/E1TP+pEgkjRWuNkmBKqW2AalBjPexBrqUXGI7mHLLMsYNF0zXE2dd8EurH
	 i8hEhzzjFp0VHJHM2Cc9JC3FMAGyoaRDWjFWaXhqQfihn0/l2+CwDEKUwyxMWhXTW4M+l
	 EDhsWJOdcJIzm0SWmxSaZci61Ollp+61a6ttSrMNUWQ6E9DqCivEk+Q50W9V2TOikNhUa
	 yCiTN4/Eh3cTUIpnMVna3ik4mrRuCVslfd9+lF2PALuuED7SkcIdsNy+DsOJM7BW5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390797;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jYXdFG5o9DaTxpKW0ZWQWgDjIj1QofSedKBVWC9twyo=;
	b=Af2jjv6Pj59YaLGXFPpXqEtc8ptOGLnXhCfH7EZ1/2r2X5/nevcI9tVWfVB+KIlZrVmc
	 fTeXygKF9PDhwh1j/jwAwXeZkq+NFM+y6KhY7RFEsRgxlAWI/TykANhmNIhb3YbrrOddS
	 t4HhpVs9JQG1e+HeIEfjRjFiOWur6LpDdNZU7sNDZwYsKbeap8csY596bUS7E4mGq67Gk
	 pPUDtJiAfPqeH7/zALO4bbDaTgNf3FuKiSCTVGrjbcC/TpbfsSjeMNEIWRV1+FHj/yZmx
	 1umYx08YRaJLLeY4qHV236xwsakvq4YzWL6SBe/nLheBEadiS2cxz+izXDwQbhe9J/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCuyzrgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B87606A322;
	Fri,  4 Dec 2026 13:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCuyzrgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2B21F00897;
	Fri,  4 Dec 2026 13:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390797;
	bh=jYXdFG5o9DaTxpKW0ZWQWgDjIj1QofSedKBVWC9twyo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MCuyzrgww6j4RUIO/wwo24e73XWaWh+t0t68YHjCZAVd6pjF68u+M66tKPnVvKZra
	 zR0H7/kisE9noSBXpzp1zpqrHNlLYMtpwMcW5m3k9QAca56ewIbe+hOACwTsSCGXS0
	 plfWvY01QAXF+F3n07spubcDulWVpbIYShH7rS8I30PWKvCtE9WNapOXyPbzjwZsZg
	 z+xC9xqtt99NvICQVwKDt6AGePzjRFh8eudlZEkyCuW1pjPwkzGQcEDwK3BDrLOncA
	 4AKPM+sEXXGhD1S2olcapJANlGnvWaJ0Qneq4SQ7Tg4h3m2FsSug0SdtHoezm+9HKR
	 Sc/KJ7uJx2EkQ==
Message-ID: <20dcb6ea-c444-498e-afe7-29f35bfafde4@kernel.org>
Date: Fri, 4 Dec 2026 14:26:32 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204110214.40106-2-me@jakkapong.dev>
 <axKwUeYAWOxVldNc@ashevche-desk.local>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <axKwUeYAWOxVldNc@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04-Dec-26 13:21, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 06:02:14PM +0700, Jakkapong Saksrisuwan wrote:
>> The MCP3302 and MCP3304 are 13-bit output ADCs with pseudo-differential
>> inputs. They share the command frame and channel layout of the MCP3204
>> and MCP3208. The sign bit is not counted toward resolution, which is
>> set to 12.
> 
> Did I miss the cover letter?
> Always when there are 2+ patches in a series, provide a cover letter.

Side note, I once suggested this to a person and a certain senior maintainer
pushed back, saying I was overcomplicating things :)

-- 
Kind regards,
Joshua Crofts

