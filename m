Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236111;
	b=HQgxHWimMSU+kyW5e61n1cAUsgIHvM/GzpaA1xi9j2RJ5ebDyY53a34dLVdO4UupuVYJ
	 AdTiTS45uhSIayhrfcRJcY7oJNNGMIqOrK+29iU+ByYc+daP9kp2dE+X5Biu45FPNtoOX
	 S7aovIiw6r2lWvjTAwpGsUbXl7D5G/d/aVu2JqME59ji62c4nnq1nFQm1NwTDILcrvAf2
	 AwJ5L8WNTlMKtbGuxFlJj29Q11PzhyuL0bzFt0VkHqg3tD6E27Zygajn1vtb94Cv9xgxi
	 RJfFH1unp+7zUxUBVHsJuYS0EbFu1TKiMHm6z5FxZmXNs7DyndP2L2nO63weoymPaGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gudd+BMFaa2NoK8sAW1UIHQCqEoJu59ZW2DL5bNE+zs=;
	b=oJyTcM/exoB9NfRtACvlTqDhRL2mweKFTNNrksZuot4Z0NAa/iJg4+qwCYrr+/V0kSdB
	 pecOZIjT+/sKVPuOYY2NM5TXcR5BiISyWoxK4W2ZIsXyfMk5CIlPdD2Kds708NrzJcy7i
	 3m2tUXg4R+CgKmyow0B5TVPO3Cp8cEK9NFq1JIasxhJtGz2Ssm1nSotpU1HpT+A5OZOOF
	 nDnEa1fnCKuuo3jXX/9N6GSC0Sib2qeCFAwA6a1LlralAWkBWEFpvy1dyx2BpgMzgZ+zY
	 68cA95kFfQ1qQ/CgzxzWgi4A/+3PRd2tJrw5bFF+L4QPPqjhvImyX19H7LB+defvZHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=melexis.com;
	spf=pass smtp.mailfrom=melexis.com;
	dkim=pass header.d=melexis.com header.i=@melexis.com header.a=rsa-sha256 header.s=google header.b=CrEWLcut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA74F606A329
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA74F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=melexis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=melexis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=melexis.com header.i=@melexis.com header.a=rsa-sha256 header.s=google header.b=CrEWLcut
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52640e8b95so563508466b.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 00:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236109; cv=none;
        d=google.com; s=arc-20260327;
        b=rMuJkx7oqdWJ2CujaVBeS6WUhrP70qGrt4KeUjvZysUZeeQz0aQoC8FRZGQYMW34/T
         qA/SWJ4FCfj7z3a5iMArL9U71HYzZrW9AfGH405cKxllebazlcm7LxEBg3ncAKz8PKo3
         JJuhmhq/Q/XSo97vnI/LlThlaDSx7Q7GRUPmiuHWzeHyqlhn8Eydati50+/K7EQ3knbw
         DSdaxtJn9hasBhBTmLkiXq9pjyy9VId17KDBbBtIcstVKVTVB6A+QoiBJYLELcSqSgTe
         Sy3P0UNAtvczYVfSHeTmrGQ6N7YcKstiNxbSIIEZ9KV7RI5RmvgaFtUuzGY9k1oHiZOA
         fCHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gudd+BMFaa2NoK8sAW1UIHQCqEoJu59ZW2DL5bNE+zs=;
        fh=GRLaR16eXiWr5uuuBFrhwiFlmZcgUbRzfqfpTWNefHA=;
        b=LYMKY8T4oyVJVFp9HqTAA855cqRHIKDyoTkaBwR4jqYHIdPLrQRr+kDzIPDEBXs7pY
         VgusfgU59FC/5YMily7PncdiOTj70wehmMdFZd/BTlBG28jc2eGVYDalHeRFu2PvsxdV
         IiKz5N8EgQ0z6GYYltJORcd6SzpIiQtUFwLKhyyTryjb9kpYvmIJ5qfXHHcUbrWWJSqv
         ckSTtisSpKvRvlwLqEMbTsjdKOqRP6bdytacbjDnQPokIGD6NOyD6MiFtaFbyw4xgVBD
         TxAjj34ewhZiL+kraY9a4djsxainWgGN5tYUW5xYlEoHubPK1rGNPjNuCII3o2QnAhv+
         jZQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=melexis.com; s=google; t=1797236109; x=1797840909; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gudd+BMFaa2NoK8sAW1UIHQCqEoJu59ZW2DL5bNE+zs=;
        b=CrEWLcutpPdnseeIrBZUaEcunx9JmkWmsSLRnTM7CBNb6TIh3sdRj4hypZRllQmOD7
         xqpVq765/M7Cn7qLCRPoCslYoHeYDLSSXLzr1fl0kEepRekA/6uriIfdUwFSXbJgCrO5
         WkGV/GHlUM4EpyxZK9DL+8pbWoIcIFqonfhSTcz59s07no8RYJOs8y+iMgFMpmO6j3x6
         er+o8kURezd0Xnp4+z9VPa4i3XsBWOQh85dozcsbxAWZZ/oSvQhSjv7l9EzyEHn75i9p
         APXdPSR4mq/aTs6XUtJjVN1O1z9DqLRKI9AR09Z0v1piu1ekUez8O3r56wv8/xOROZ4m
         oqDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236109; x=1797840909;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gudd+BMFaa2NoK8sAW1UIHQCqEoJu59ZW2DL5bNE+zs=;
        b=gfmsY51oSNhG0GdRM5xUHZMEFc95pXJtmCLC6/ezCEliUETfLsq1+yAzddWGmI3OEa
         ugBBdCMJw7+R/TwVLFebR3F/NQ0sCLZZ7QfcO3IyadQUvmqkUY4Ss/4b+Cuq+TqTfdO7
         yS8aSeh70pGIpNGSxy9U0/UKXQ4b8HrMkwHtGMApAuOVn7WWNhNN0It4qfktI9G6Oc0Y
         KnKsY1XKZd7UCNLklrgio0fDhxmksrzmqisUgR3lOTF6X2jLdquprkETyDnooYQ8hSis
         a8cBcPayV0ZM+uNIpHY88XI5KCMHBPimI/5g+xgviqPFSHAFrtAAPgTgj+sA2OfBOyBI
         RE+A==
X-Forwarded-Encrypted: i=1; AL+hErG/cXac1vtUwSjoPWP3A1ykMNxILfk/vzFw/ESW4kDn2TpaY6y3j3poaoZn+EQbQ8uSF6M6FeN9sr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1041ClXS1d6bpyrTcPw79RfnP26dL+l7YehjWiZ/copvtMGes
	CtBqXGPn1Nb0LTqdxvU11S7GnpdGyG3fBjHtXaD2g2O/zvO31u0snt3+fbr4ik5qGXIZjARcSWI
	SaGfD065EWuT9VpuOOKgT1A8ygS23vS47EGz/unse
X-Gm-Gg: AZFdTZcYiHsBtGdSs3Gx2lFau2Alg6J2UC1lResfxMMCV+R1ruvdyAuHRtPeALj3J+s
	L3DnlEiGZgam4Gdl7xbDStR8jwRZkwVCgdkgSZFVsLqeGPAUv6HY3JJtidUTK1UUKn3rEPBHJhy
	Jm1OeQeju9yh8vlSebbvxuKaYBdTSgk2zD2brInqNWkISR8vMidDIol1pb4x8/68PhmRwX0POKo
	kzSPCCDWkrrcD1E1y4vXtCDNhObvALmFcwwuaLcvbtAFd3lyEdMGMiYOGVCKlwR0a8TDslyljN5
	sFLY+9K3qzZnU5hMLq7UnPJFj+8X4EnjP2uczGy9mlZNj7OrXYeTWYN/1Rn5XZLfvdsX1w0PDpP
	9NvuMinzf9bWL7QcJLvwYEpJV7sGuJ83kIA==
X-Received: by 2002:a17:907:c17:b0:c46:2987:2169 with SMTP id
 a640c23a62f3a-c55f397ef37mr293109566b.24.1797236109228; Mon, 14 Dec 2026
 00:15:09 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
In-Reply-To: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
From: Crt Mori <cmo@melexis.com>
Date: Mon, 14 Dec 2026 09:14:33 +0100
X-Gm-Features: Aa3M54qTe838hrdcHULjE2EBT2joMRCzVuySUvjf7-CU8ro6J_4tmo39ytYgEYs
Message-ID: <CAKv63utwrxz2ZoD0czmTnijOQNWv2wfjh_YZi0GNf29rs74fKA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] iio: temperature: mlx9063x: Reject zero emissivity
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for finding this out. For whole series:

Acked-by: Crt Mori <cmo@melexis.com>


On Mon, 14 Dec 2026 at 01:20, Weidong Wang via B4 Relay
<devnull+weidongw.illinois.edu@kernel.org> wrote:
>
> mlx90632 and mlx90635 accept emissivity values below 0.001, which are
> stored as 0, and the next object temperature read then divides by a
> value proportional to the emissivity. Patch 1 fixes mlx90632, patch 2
> the same check in mlx90635.
>
> Changes in v2:
> - Reword the code comment (Jonathan)
> - Add the mlx90635 fix as patch 2 instead of a separate patch (Jonathan)
> - v1 of patch 2: https://lore.kernel.org/all/20261213-kbug-l2491b-v1-1-648cc6fcc0c0@illinois.edu/
> - v1: https://lore.kernel.org/all/20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu/
>
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/temperature/mlx90632.o drivers/iio/temperature/mlx90635.o;
>   no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
>
> ---
> Weidong Wang (2):
>       iio: temperature: mlx90632: Reject zero emissivity
>       iio: temperature: mlx90635: Reject zero emissivity
>
>  drivers/iio/temperature/mlx90632.c | 4 ++--
>  drivers/iio/temperature/mlx90635.c | 4 ++--
>  2 files changed, 4 insertions(+), 4 deletions(-)
> ---
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0
> change-id: 20261213-kbug-l2491-2e0b14a70c19
>
> Best regards,
> --
> Weidong Wang <weidongw@illinois.edu>
>
>
