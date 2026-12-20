Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780301;
	b=l2P2x62l4XSZRsmxHPoMZq5aMHhHfQP5Anklpnb/2YVTSYUHWycBIxVycQRxFSKMSykx
	 +Nm7+dUP3bsomXvI0OCJFeJF0qiy310xw8xv74iiFcOt7PWECgCHm+Yzs8v9dc+G9j7Cy
	 5sflSqCPE+eEgF4vscbD/xqf/67qkaCk/pCDxPO0MwK2DuhIsZtGHrN0JClLhNCV1t1Ze
	 6bH3DVnDmpnEsoVyBW8pPnNcl05oZ2qHM69E78TPg3MevJPI0s03/GLTCYk9uouPCggP5
	 f0ZpbnIFI5oCGxrc8ADmrYBoeG2Klq8YiqdizbGVVvKufA8JFSsQ/QyK/nTw1okXOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=28D6vF4eAH2TdJ+Pm5k0dkcev7/tteCI7/Pl61BrdzY=;
	b=48aZAnT8Md904OXgd/dZasRvZEZpYXJVVFW34XgdHv8i3deTACjiZaUVMk5/G/CEcv38
	 z0hm+BmB/9vRP9Hsv7XkdRo40wv9nXudPITaSckWDR7OjexkDBWgLOg72leT/AQJtU0sq
	 ho/vjOH96ozQq6/FKaRuV3c3G1/qXyug/nc01QJLR5z95ujcZhNkFuFGD4Pu9nO+H+/CJ
	 lerM98bzPAG8d3K/vz8Jh7cUhpETqWv0GsAfGNTT+lxwhkCntjN4ZtxzRk2DT1YDTOCYS
	 CUK+VH1P6V6+wCce63jGY9IravKAKM2BX0pXjMk0d9+CyPMqVAieBCmbDvRSrp+uJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZH3e6cM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECFE606A31A;
	Sun, 20 Dec 2026 15:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZH3e6cM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC6D51F000D9;
	Sun, 20 Dec 2026 15:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780301;
	bh=28D6vF4eAH2TdJ+Pm5k0dkcev7/tteCI7/Pl61BrdzY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SZH3e6cM0S+oeI+VnNeddEki8Yug5zEnVLAshOOah+d8bO/YHRlnQlQCnsbymrON+
	 zjvgy4MUxGa1KMaWSM/lcELV3zAN9+P3ecdq1D1eQx4hNOj7PiFT/XUIWpgTD8lQZI
	 l5f4o5vZ9kgkDjFtEilegSl+qlOMrOcvs7LMj+3V4GYbf1VucIMqtqukD7lHCZmM+G
	 7Swv+z9OFbdvmytlnQ42gU7klE+BLgnEbwrJg5QsXZiaWl7XOk0OuyVj+eHVl1AgyQ
	 qDWoAoamji/TSBDP9B2M/3Cj94MGUFbgB7c2bJmhVv1fkDhA7zlA25G1/gMD0Wl6vh
	 gYihsGJ0XLAeA==
Date: Sun, 20 Dec 2026 15:24:52 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/3] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <20261220152452.3e279dbf@jic23-hlaptop>
In-Reply-To: <20261219095752.9193-1-me@jakkapong.dev>
References: <20261219095752.9193-1-me@jakkapong.dev>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 16:57:49 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> Add the MCP3302 and MCP3304, 13-bit differential ADCs, to the mcp320x
> driver. Build-tested only; not tested on hardware.

I'm always a bit nervous of untested device additions except when
they are done by someone deeply familiar with the driver and who is
testing with similar parts.

These seems simple enough that we shouldn't have a problem though.
So LGTM but I'll leave on list for others to take a look, particularly
to get tags on the dt-binding.

Thanks,

Jonathan

> 
> Changes in v3:
> - group the parts in the Kconfig help and give their resolution and
>   number of inputs (Andy)
> - drop the two comments on the MCP3302 and MCP3304 chip info
>   entries (Jonathan)
> - let the MCP3304 fall back to microchip,mcp3302 (Krzysztof)
> 
> Changes in v2:
> - add this cover letter (Andy)
> - convert the Kconfig part list to one per line (Andy)
> - use get_unaligned_be16() (Jonathan)
> - explain why no fallback compatible is used (Conor)
> - describe the parts as differential, not pseudo-differential
> 
> v2: https://lore.kernel.org/all/20261208040902.66513-1-me@jakkapong.dev
> v1: https://lore.kernel.org/all/20261204110214.40106-1-me@jakkapong.dev
> 
> Jakkapong Saksrisuwan (3):
>   dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
>   iio: adc: mcp320x: Group supported parts in Kconfig help
>   iio: adc: mcp320x: Add support for MCP3302 and MCP3304
> 
>  .../bindings/iio/adc/microchip,mcp3201.yaml   | 33 +++++++++++--------
>  drivers/iio/adc/Kconfig                       | 10 +++---
>  drivers/iio/adc/mcp320x.c                     | 26 +++++++++++++++
>  3 files changed, 51 insertions(+), 18 deletions(-)
> 
> 
> base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b

