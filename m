Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483290;
	b=YaU37Bwm9X+GjqFVTO2M5msuXnxF+fNUbqFCHsr5fzjN57NMUTIwCFq8fo0dLksT4n4q
	 ZdQfB6yJo1Fo6ImkYJCM13ykLGYwKMM8GAXrccoSZGCqTMs4Co5DsZ62/9g1cYyXp/1jy
	 tEeTXioUsdGLSLhgsPre/QwOEx2c+3k+l6DYsseveYnqQHaoaI/VQEUCNEmJhhmiQmWde
	 p74NnmS3ovPefmkLii1tBa+FaT3tI6iHecAlTVMBxykxI+Rqg1IC22QOKSyy5X5RrRAmI
	 Y4y39weqpiwYl+Vk4sTwlt4F+oq34Y1AbmDBQeRIkETqCcAXZdxiwt2MPAtGntrxpNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
	b=XMF1+f2VWM2Hdxri8u3lh7kaqqKH0BuAEwubzCS/BEmICTA+dV6yAAsGiKA2GK5SB8bR
	 LKQb0Bz4J7t9Jx9cLjwHWz5b1rSXQNLUF52OY/C+h/vX/zXRWeCYrwlqHxm18+6Ts11rn
	 GGAE+pKAkT71KgCCxU+MDN8A5DoLNiGlibwRvKd5z+0gP77evoLMwySwqyhJyf6tWpiQZ
	 JdH5paWoCeXB2sXN+Rf39JdpiMyFR1TcWHsh9KS+HxUoCO87HU6VcIO+mPVD+J3nmJUTY
	 VG43QQywCAYUm0paVKJk7T2b/kj+gN6mz/8EgwuTwWNchHKltcwCBcluGYnQ7HVdKzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyu+uZey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547F4606A320
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyu+uZey
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b2ca9f8dso290531d50.3
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 20:54:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483289; cv=none;
        d=google.com; s=arc-20260327;
        b=b/nzDoekAn5ey6rLXvI01ZV//h1SwrhL9eNMDUCJwtAiu0w6+66Z21jQgVrfrsERL5
         Hr6VjPnu7XGDvfoKQDYiHKLqTPCcS7itsucWZoox/EtgT0d0lmd+f3z/1/v4yvr3ZDfY
         gE67DhAMaYbgLgPGBS7BFnvUM+aCKyT0/T0vAxbHf/lTm1MkqBCSSjoBGzmjcxV1SRVh
         fsCQjC+WwrMn+7hJ06faAnxHSEXXyAPQgBk2Q2Mb2LIjQw1I3j+nW8Jyfl1OOVjaba8x
         /hTDJlXUv5ZF/iRISqw+dLQlwjinxQD57aHACARHsBu3W84dKGI8ne7Os64aYE4cF9tz
         c83Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
        fh=m3OiPMOlp93un/nE+bQfpWnIv0Aygd/Y1D3BTdjdZHs=;
        b=UKmYB5djvqRb0cqt1GbFVcVna57XOR1PSoCAlj8HvZLkpOri8dFhEA5GNcIMXo7hBo
         kuzfHzerE6jc7y1hh+Q2ivXWBSUHK/dFBaKwdE2kFVehzJwN1HFivnF44+KvFiXMrC/i
         iq9PKr6a/tMfvY3RSmGj8L8SnOaEhpr/CAMdMvPaQMY6RMLBxhLO6/hY0JUosaZ9ktyU
         5+Pm9CsTHDVImDNgKq4KMLIWeDRJinvHv0usyiOvw5vboHj3zfuo1xtFdZsi/UCADloA
         QdUESdmC/FnNcQX5J5uLpPnGD+ZjRIFF1OPY8ylyYwSEQGaPmfJs8lvpSRvI5xa0kQ4I
         S4iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483289; x=1798088089; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
        b=Nyu+uZeyY5RCgiYspMAfBM2/SD6TQNvKzZw6bxNjq/k5P+4Qelp1WuW/4LHpsHIVKi
         /6ZI25EgGHyujhgQPkTdR9ls7mhLAfGC9Qf+UC2NzK4Q4Fyo4GmbS3T4VIT4uXo9NPJz
         QLbBan0Yp9wVHWLHDtEdHSyz6/nOQoRAtKNXsXwZvSk2Be4sTlvli8MQUAXxpoVaFpnq
         JoaX8TZib6rQe2jxPXfmqGxGn/67gIgYRkYOarJd0YOalGDMXlbV08sNXHW2cLfJepF0
         6ZgYlg6QjHShqWGbge/gXrc0HoEW7RnHgJiTKmQiUv3f2h0A1c57ce3E5smSEzDPggLj
         Ryaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483289; x=1798088089;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
        b=TDxFCvYKF7/GX0aQNO/XjbR2Tf0sQlM02Ar8pT9517NSwj95L5d6TJ2af1WtJngkQk
         l8Fsc571o9wGPzFmh/O/FAydP/OU5pVd71H5hHVH5V6tr0uVcWLSeoOLRROXqEII6IMM
         WHyx9171z9cNDBDm6JeP5aM6kohhJBU1msukK3QEPV3BmaL74JJXUVPKTs+Cv+guQ9VB
         OmmrAkT3xOZVl7Kn2igMyEKDNBCy6qfrFRflCb9iX0ioPKX9xZPAbgybOvSbFZHN1ZyM
         avXilyZA9BzQfxIjSImbGKZvkz+0eAJnzVKDZ5OYxTKKLqMsxx/bL1h3WFHQolYr4Yq9
         NaGg==
X-Forwarded-Encrypted: i=1; AL+hErHa90SrtGiNj8D+gkWCfhRM677Q0/69PXWQ9LUFW9YOLtHoyh6BjcCpgAVmzuSVjjxdmQDpQr3I1aU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcrym3N3hwZRqTMPUhuQ8c2Yx/aregckrv6EQxbUv8fbCJCpo6
	eQeDsWq29DeJoSj7LRK1Rnzy38Xgh1Dd/ze1aTtMHzZVOwuneq+AKW8vRAlp0o49ufgfr/aglJ3
	8doaaqRALBlY6mwifoZdi5TGON/s7EKw=
X-Gm-Gg: AZFdTZcMp/Y2XCPqA+LqI6eL3wJicKzkk9oWVuEjKhi9EAz8flRlAmEQgHFp3bRwyM3
	KVBHceB1iAYP31jiBOQ7Axarog/aV9eILDcxLsw4/VEYGrzhvNYbi3zy5mrLR5OEu54CPFswRqQ
	VTj29YIxQZmdSkRegVGWYQPyau5nSoqRLPxlsJeUJv2clSYEjPAhohCHxnOwuTNFlgRQUpJ6sdf
	lcEpP9N2KKtd8vta/YQQWgWVx9SxnHfcp7hZ/wVQ8ITCHKFJjihElD83g9AThDH4rHzCaE7Pb9I
	HCgS4rHmjPV2earjo9GAzA+WmT7ONtUynJYinVjCPeTRK5lN7f8eF0zJV2NwTyGN3DkCPy/go1k
	Aez/j+diSAFYH0l2A9P2jDjMx3s8+Pghpw1FS/t4aWc2dYDITosvpZnvV9iyzbsSwum5AuKQabA
	NLz2GCko2vKW3c6g226/874nIyAeRbs0KCPU3/4dUMDAIsDdOQ2QHNsJloBaM/N7E1pV4ryg==
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr187385d50.14.1797483289422; Wed, 16 Dec 2026
 20:54:49 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-8-punnaysharma805@gmail.com> <ayA35ClxKHON8i82@ashevche-desk.local>
In-Reply-To: <ayA35ClxKHON8i82@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:24:37 +0530
X-Gm-Features: Aa3M54qLoIksakxpUJp1LZqsNvpVQvaUWWWjXkwu0D06H97KYEV0qb1_6D99Yrc
Message-ID: <CANw-i3k7bPwE1dYvC66aVx6harvNBy8o8jQw82rf4EuHFsVn6A@mail.gmail.com>
Subject: Re: [PATCH v4 7/8] staging: iio: impedance-analyzer: ad5933: use x2
 for 1023 settling cycles
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:39:32PM +0200, Andy Shevchenko wrote:
> > val = clamp(val, 0, 0x7FC);
>
> What about this? Shouldn't this be also modified for the consistency to a
> higher value, id est 2047?

Yeah, right, makes sense. I'll bump it to 2047 in this patch in v5, so
x1, x2 and x4 cover 0-511, 512-1023 and 1024-2047. 2045 to 2047 still
end up as 2044 cycles anyway, so nothing else changes.
