Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934640;
	b=fbvf6UG9u7Z1kd+N+FgzoqOYxgJ9ohMVCmUJLothLBaxCF1sdDpNUAzkr3nb8pTi869l
	 F9dsvKeS1xln4oP1C15I8oY+DI3a9hNgx6b/rWCleLDJSoDrTANBG/xKSomlC9eBPqz6H
	 Bvg0uTc3DLZflZXq2q2iF1q6xUiWGsH1QWqA2crKFyd4HTpRemBINs+xcEpI1QnMd5x/Q
	 +fi/p7Iu3VgdLthdTqiHiUrHy0PeWaP9loeUo5ZnXvX+tl+86B/wdTDKTGzC1OhFAF8S6
	 tirpPOCMDQat0TEpaoqnVGyLCB8bd9eeoeUwzuyJSqDk1zInAuqoK00gyKrqzmrWIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=idvsBd4Wsda/lRhDZbYsTCuhOBDSKf2oAiJ2zToFDP4=;
	b=FUQkZa4a29dNNXp5BNfNWgVPWnB+2QyjRnqfot9AxVK7JWXcYjHXBSd82uUdf3mS0eI5
	 g7KniF83ycHl0vM4MeGew43Qfq5cdjvHgD2sUOsz2nQj/QMjTpCEKF+6NOU89ZJa6enMu
	 nK+AG/W7utbQGkQRvCtXy6oRycRy0CsllHFsNYAeilTQq7P0TxIXJzah/tMNuLkSNaE2x
	 3jo0oDjmdq4ZWVfFINOOUXptNb8U2/0L02rGuXH5BEOINZrxGDytSvGAjTdsTyzH3pnpI
	 VGNjFWfMnlk70q+qSqPC/CL/ctXpR5Fen2leL35/zdRDfuQi7ZacbzCuEeVOMLjt5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UU9qDS+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3E6606A325
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 20:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UU9qDS+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9561F00A06;
	Thu, 10 Dec 2026 20:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934639;
	bh=idvsBd4Wsda/lRhDZbYsTCuhOBDSKf2oAiJ2zToFDP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UU9qDS+XZ+GtqZfvmgZF5L8d3THczwlk30z25w8BfN12b3plMBXhO3amBVhIIKYMg
	 6YpfBeMh6/Md/b29kIdUvGJkLkvpxBIonvzlPeNQYTxXEKUVhWBJMXih/8b+GIonXj
	 a1i18GURQhV8rTNRXPrcsMrvTzAG/f3DfXv1k1L/ksADG0s2CtzQvxDDVGgIJJLyA8
	 Wx/smKaZAPE9/1SyYCDoYYky2EesqpZeUZJ4PzZRGJU7BL684N+YBuoAAIirN9ZyeS
	 Hx+TImkAQNW7KBTDV5mInCJBonVUmMhCX+wUmhvOjErtmoybjCB/yBUuMxqgS4UnR5
	 TNwWHDrv9HJZQ==
From: William Breathitt Gray <wbg@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 1/2] iio: MAINTAINERS: Drop redundant iio list from drivers
Date: Thu, 10 Dec 2026 15:30:32 -0500
Message-ID: <20261210203034.286740-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210072215.23745-3-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210072215.23745-3-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1503; i=wbg@kernel.org; h=from:subject; bh=/8MxTKBLmWC9On0QH9gNEV5rYJmpqAC2kss8/fVmRNo=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnS3NeXx9nkZRxoTeWpe/lgylRByfUWZdM3/3++v/Z5V YjE/4gFHaUsDGJcDLJiiiy95mfvPrikqvHjxfxtMHNYmUCGMHBxCsBE0mczMhz6x3+hiGe6Ts20 e6eP8Z7fJKSlMq92prt+vZ9C7MHW6TcYGR5xVJuVBpa8ZPqd5PMyI2vupQ8WqqFa7BXyx5csWf1 LjxUA
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 08:22:15AM +0100, Krzysztof Kozlowski wrote:
> Individual driver maintainer entries (not subsystem) do not need to
> repeat the generic subsystem mailing lists in "L:", because
> get_maintainers.pl will get them from the subsystem entry. They only
> need to mention additional lists, e.g. SoC-specific ones, or list the
> IIO if it includes any file pattern not matched by IIO subsystem entry,
> like driver-specific Documentation/ABI/ files.
> 
> Having the list address listed for each driver entry is noticeable
> duplication of data without any benefits.  Better if entries contain
> only the useful part of information.  If list address is ever changed,
> then less places would need to be updated.
> 
> Change has no impact on get_maintainers.pl output when used by tools
> like b4, but when used manually the output differs a bit:
> 
> $ scripts/get_maintainer.pl -f drivers/iio/potentiometer/ad5110.c
> Before:
>   linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
>   linux-iio@vger.kernel.org (open list:AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DR...)
> 
> After:
>   linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
>   linux-iio@vger.kernel.org (open list:IIO SUBSYSTEM AND DRIVERS)
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

For the STX104 and CIO-DAC entries,

Acked-by: William Breathitt Gray <wbg@kernel.org>
