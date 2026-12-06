Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559155;
	b=pg+y2klH61OWP9Z+G2phkfD2hoFQe9wPlTYIFZUbaL7dBM3xj5X19nuRU312VlfWiRlN
	 /eL8GIRf0Kq33ZN5ja19ZeX8VWUZhL4leXkqjZO/gWTwriTnc7h8l+GpO1L1Hwkgds3NN
	 GBwDfoEz6rUWCEeyqFOG+ChT2AxbtTlC9NTBcAma0oaecu88dUd6oppvL68zaEVcr9pj7
	 wgMAAkVWBAMCXLeIkerqLEhPISQr5IJgQopZ0+X/kpf0FQ6vkqQwQfUujRpG6cwnuGWhg
	 vK4SVvJKYbmorqwl3GFPdpAoJQD1BHYIEqCguEcOuxpoHzEbZbSJadVC5y7hCsa4FaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
	b=kZecjtOYtFOH/4MjR6kZbzpw4eK3QQlFMUIqAm9+8KtZajR7xiGCG0CkZ2O0a8vqcqXp
	 SvOE7aCKr/MZf9adTCIyP9410aEt9InGynF4DT0eEO/Nz9Y8xKyutVhG3w4fdAoK0pZv8
	 Ymt28yd2RA2UjtkRKvcyUVz8t4eOsT4nHJuC1fUKYsW6g/eGzgvMUdflovwPffNWfLzew
	 FYTSKHAsuXu6AppWBOGwUVDWpjwCCeqoDfMZEf5cVm6JsDcoYew4/spfpn1rw0FbBGwxP
	 Jz6Sm3CkhGSwYoKCkybw1bxvLqbZq4yxT9r9qLAYepNXe8NTpHUk9CUEsv39s73R3nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTkaIdF2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB72606A326
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 12:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB72606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTkaIdF2
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso16543851fa.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 04:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559153; cv=none;
        d=google.com; s=arc-20260327;
        b=pev7JqTIBDCbawF7+NCBfqLIE+WSd7OQ4L4uCjdlxap9eoz3F5y2vQLKWyG6aZugCX
         cQr+r+qbGiexsWzcBs6yUFCNMp5gfC9b+OJtdTh7HDO5pwVejuIPk1cxKA3LeTrf6AZa
         /3mcabVozo5D0Sr1SS9b/HqDe6pzYcaAFsTgf5y4zmvMdV0x1b5cD2Pd9XE4h6/nW/gk
         9TGMDG5DGIFKLLnOQ0wUiYMHXv4NFxGUQuISioZrVntv/tmgDj98GKGtVWrWA7oQhrsR
         e/2MBatH8GjpdbLmiUcdWahz5Weel92cFSwobZTPIQd0IiJym7LyuUuGx76uRwAC109a
         ilZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        fh=Xq6t0Xtik/Z/R+gy5RtJQsWFQ8fGWBXeCbCQYCHesIk=;
        b=fqZsgBTSZVe98pAz3Dtk+nXRGgdnWh8liAWy9qW75gGD6jc0ws2Hpf6XX3eive+4fL
         L4OiYgmzS88MrzSxrPPybMzp590FVLbhL3zCQsTE+bTbw4AhEdI7AQen4JNbXZLJKWI5
         Uw4LAzFeCeDHnq1gTA4T+L9x9ak3eEFH7kysO+aOmu58/QPq25kGyaRb6sVgq9ilmGTN
         gfS7AzTKjx42WoPeeVCsdUxTP1LOl+FNnWXAQ+CpQmFeAasGoYJEJhhJh6uEavaafhg7
         +Ivb3kepufMxaNTSTpV+fD2Z58nEMeVFxS27o7JYlvpnYMfXp5wjbsl/9nfwy3mVeZBM
         J8ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559153; x=1797163953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=rTkaIdF2Rahq2CQbyBmgRS/MRoc8SyBL2Pq/zfW70U1tnqv8av81F8rT8+NE0xKSgd
         3v+AqjbJJurWbIxzRYAes7bXYqfbSz1g5G8jdph7gkdi8Lial2dq1UXcX+RF3Pk+8017
         tnuYg5UFiFNv1lSQw8O1qnQOtUydSuI7goOmysGHj4m1DNLyPQt7vATSo7bcw3mJCPF8
         FU0FrYA9dInsxdfiffjxROhaCGiNUlcx/iHtKn2q2Q5z1xw4FQdV4CbrixU/yYRuK7mW
         eC58wA+3VSXN3ZzmeGDhRvKqAs4OqN/FqD4tF0hIXhi+60O0BWRtZP4cJSkxmGVjYfzX
         Yicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559153; x=1797163953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=kvNwtIDSbsNeLcTqct9lumtrpPlodkPrhZdCAe/sg9uowS3zOoFCV6zUcBn8XaejOl
         UwyAcqMaet9PUIC10PoUJ5/pu5gUM47a7CWUbMk1pu27KrXjETZ6LQufcYFXWLeCl26r
         1QAbXv9hO9DY9OBlgxtqlZkhoxdnYg0lfxQSTkvkbxKzKG98fVxWZ5bBd/cLNxfugx2l
         OgwNGEglo9luJ7nYdPPXSZ2KpMN1EjXxBy/0fX39I4AZV26Bxv8IQfBe2gy3bpIaxnML
         ai8ojdsd7zBBGTOF323jMjshb8ug1XsVSwWllL153IBvE7QemNZwuHO4307xKOgDO59l
         lEPw==
X-Forwarded-Encrypted: i=1; AL+hErFvI4sFZyYo71U2NjYi5wNf2oUb/wQGwlqfW2iqDpWqGbjW4nTbiK6iC/mSPkHrXmaOIiFdkFU+KKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwsyDsJbow3VIFiESFzi+pj2yGTnYdshuZXW+JF/4FB59cCGgx
	3Dj2F51g7RRfumAVJ3F45/Q/8uDdHApAHx2xRUPd7lGvBLnlYCVukrNAVQGKhGA6s22NukzBOUM
	9jzSdUDYk6tMZKCRO9PHcPFiYIdY4jZM=
X-Gm-Gg: AZFdTZfBpow0trf0DnEP1ywBNrAm24gpYpujtv+Zg2PefHHVLjWfCwe5yn1QI1kMzyG
	LHTlaCaJCMpbpQ0Re0SYJux0sSkmnnZ+UKbouKuWaG8qWsXv5tqq1Sape8BCzwuEO56QH2z/tlK
	cqUY/YXTgorWf8HvN2XQ0NWobFd42WAH1jaJmd5147SYczNcAx5moh5Y6okaYAhvjImCCsZDwIS
	ZPdAATyk/OQAQC+aDEi9R5bz+NO+LnoRvhfsTn46scK7ugCtoa8wzRmq3EArDOC4XleabWS7fiU
	YuQYYQuqzQw8qfoI3RQqFXTr/WWfIPLWhtuHrIzxkcC9StPWHayvuleJWJ7vCd0NU5Mh1D63QJ0
	8PkLPqOHci09d7DYv/lYyvHtzwLP4HcE1AEygMgtXKbkyhpUpnO/i0D3o
X-Received: by 2002:a05:6512:110c:b0:5c1:4f6f:564c with SMTP id
 2adb3069b0e04-5c3861ae785mr1676968e87.39.1796559152965; Sun, 06 Dec 2026
 04:12:32 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com> <axE-k8qzXfr0lCP8@ashevche-desk.local>
In-Reply-To: <axE-k8qzXfr0lCP8@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:12:21 +0000
X-Gm-Features: Aa3M54rJsQ8skXgr4LHUUnchxyA_Bh6cSZVY2e2ZUE02-vwUixWFZ045rV2EMio
Message-ID: <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:04, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> I was asking last round (and sorry if I don't remember the answer) if we can
> use val_bits == 0 in this case like other custom cases use?

val_bits == 0 would work for the writes, but the users I found that
leave it at 0 (ad4130, ad4170-4, phy-cadence-sierra) have no cache,
while nau8360 uses a maple cache. With val_bits == 0, cache_word_size
and val_bytes become 0: the debugfs registers file prints the values
with a width of 2 * val_bytes, so they would disappear from the dump,
and regcache_get_val()/regcache_set_val() BUG() on a word size of 0.
nau8360 does not reach those today since it has no raw bus, but it
seems fragile, so I would prefer to keep val_bits = 32, the size of the
widest register.

Best regards,
Raffaele
