Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044416;
	b=LCcDJosDZmGkF4F1MWUtZx3c+A/jUt7CbnfoI80mwB0Zr85VK0xrHj2iBDKybM0YbT0F
	 1ZAlURCpXxG18vqtLRF/G1B4uvciLzKrSIIDnMsKQX42yIggsfT/i9N1w4qnZHOxDQYLJ
	 VR9BhAkZ7boiP/Ph/uF6i+n6UgddXMxWZM2B1M2kJFfynjUJuPJ0g/AFXHtELzir7naOn
	 QPItONR44gbNZBKA1+yR35lK0M7kqmmFcN+5RjciT5m4EKO8SvoY6aSzhUiG4wsltDrNw
	 YifEyLbTqmNEUm6T1B7gEpkWugkYYErJETHTeLkBjNthswzZXWsoACJ2fyoSv39XXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044416;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5wIfT+f1mLQ1h4WweofDlOGAPHT7OMnW1yCeUCDvncQ=;
	b=slq4+fDGWWeyXml8vvaX0pJWPUThXPISnmBnak8ZQMMxqJxU0BgvoNFKW5SYSQ8yRd06
	 +vC4qPLk3ixsIp6NDv+l36fge5lZpxeo7eySdHFWeAbuy0goYSXqte6tINu/pj3JBUte5
	 iwV386UhpkgigWDxJl+GTQRsWW2/pmVz3tRzZlkVGZWmPm3b3t/1WiWMAYpLbYMRQHl8u
	 URR2StqCakln/TucDw5/o9Uag5uybgbS0SaN91GHIuzp43S8g+Svew8hQ3ylqTntL/D4G
	 qCsktd9oBuK3m2INBXA15CYCfZL17RxJ+TvWhRZ3yaIRj2+sasWO47sJFzcylE9Tu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goXlSCFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABF2606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 16:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goXlSCFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FAAE1F000DB;
	Wed, 23 Dec 2026 16:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044416;
	bh=5wIfT+f1mLQ1h4WweofDlOGAPHT7OMnW1yCeUCDvncQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=goXlSCFYUl/PcASDYxpPIrgWuOufsb/horXvSGda0dAerzDMhLOq+OeI6LYnOfxBA
	 ZBsfTW7qv/jcWrQpPqTx+Xtl2tv8CLuwUgd7RYxDlKg3oAAzbrTigv3ffyrDvXGwIX
	 7SVtSYkT9jk2EbQAjFE4treYnz5FjrkCDLFwB5AAMS/iS/uqKBE79EV7tgiZ6nlGfV
	 i7woU6sv7g1rDDxb8Pv7n88TkLtwWMGTgDjMeRn8SNRBegArziyD2hLVTnZyKuaUL9
	 plfbK2AIJCp2QaA4DcgIXbcyAHa1jK1lpTgQjZ9Oi1HUYXPv+od2YgP8U/DZ985rmM
	 HXEpwZVas2gNQ==
Date: Wed, 23 Dec 2026 16:46:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: <andy@kernel.org>, <dlechner@baylibre.com>, <linux-iio@vger.kernel.org>,
 <nuno.sa@analog.com>
Subject: Re: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <20261223164647.25c13807@jic23-hlaptop>
In-Reply-To: <20261223122552.1767898-1-Pavel.Ponomariov@de.bosch.com>
References: <20261222172701.322a31b4@jic23-hlaptop>
	<20261223122552.1767898-1-Pavel.Ponomariov@de.bosch.com>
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

On Wed, 23 Dec 2026 13:25:52 +0100
"Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com> wrote:

> Hi Jonathan,
> 
> I'm new here, so correct me plz if I'm wrong, but I thought that power
> management issues (or potential issues) is a separate problem that would need
> a separate patch. So I would prefer to focus on locking first.

In this particular case both would involve transforms to infra structure
using the cleanup.h magic and would be heavily modifying the same code.
Some of those code transforms would not be valid without doing them together
(as we'd have leftover gotos).

The patch to pull the timing into the resume callback would be a separate patch
but the rest may have to all go together to avoid incorrect intermediate code
states.

More generally you are entirely correct, but sometimes things become fuzzy!

Jonathan

> 
> Kind regards,
> Pavel Ponomariov
> 

