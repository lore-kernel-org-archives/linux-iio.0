Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131618;
	b=gML5sPxEjQWVdufMZomGPKVJbIEjPcoLWWJH4wIDHISGdGdL7//+b4kxaGYueJTsknqr
	 AN0AaHaSyC1MYm6zf6NHhsUErZRbdrDQRiUBzhePD9vRNCMFNk+aVb+YZiqkewtmfpMfg
	 uvl4zFuqupurAScaKbJovd1YyzaglQ7xFZqwj0f8gmyEqq2GW1otlEli1rqjhRJF8vcq+
	 rVj6Yg+hegebs3VZFI4yIc9k0zppzS3K0ZYRhwurFV1wFFWwhxAVQyAB0UDE2abtTH06/
	 /a7KFEcpinSh7DBtU/hBgIqW4E8/SxVfC9wbwLPg8Jp8Aa1yRoFWTyrnysFrMYur2Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Tn6KAFrxqq6a1MXJgll2WHlDGKpec6jmVpVkO9Nsx9o=;
	b=XRhtMlkYMs8HhzEhPQOFR1dIlE7gTpOge9eIpg4Xe761EaU+o8LEMjQE3y9CD0L1Cl5w
	 rMp6mL6nq3ucyGhvC/EwNkajoecEHGtFkoakJd1PoA196jA/14fYhMWky88VSjBjtcwTN
	 XoXTU5u40xeOm6AkRBbCB/jSGZj5jAmUp65G8pq5zKQdB5hqyHqQdMaqjDLiSoyyrDwN/
	 4Ej6k36QwBSfBgccu+x/3B6+CaYZXmWZPfw1wz5KcdZA3Ty7S9EO6rTooX42TJLAjjSRC
	 xc1XcoOLgDp/+1pnnKrDGaT5YSthV+JewK1a0YAZiS3g5Tcygiw2PphdnPoICuU5Erg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5T2pBH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D16F606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D16F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5T2pBH5
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso1450614a12.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 19:13:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797131617; cv=none;
        d=google.com; s=arc-20260327;
        b=MrHCjnmhXXWk3lPYkbcr5GLL+k06PydhsHvV3svWNmPIjFrV35+ZaWT8U+Mx19+G7R
         Srh+jRy2zETFkKLoG4WW9AxMtegH/ktC1nq3+h/q/13UrxH2ps9xy52xfWQVXktWSBWp
         cF+0cFIS+KLcQly+VGYt2i8UitmcNJYElHxGBRkZ4GSFab0t97FLyxy29RSGG/b9oHoT
         zz8YqEsHlNLJ6MijDijHtYtpxBZNzMsYO0xFf9gOpcRn7CuFJeeSPiGeXqbE8BsjphXl
         DVLXXHKgL+vZlMupwr0dgLNCRDpa5x6TVUdATRq4l9ZuBBDUeaDeNgMnCkU0cAAEJ6xW
         r7HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Tn6KAFrxqq6a1MXJgll2WHlDGKpec6jmVpVkO9Nsx9o=;
        fh=UgBYZBY5jkXAWMEwoKHvwErUcjnqX8+qjVF1LdnYtHo=;
        b=KV84IrEACr5Rndy/uuah3dz0Pz2JfWs+NOO6lDVduyXDovKiG2h8d7urcHDMd0MtGd
         YNSxjbTDPir7bMvsBTB85TgWv82wEw8KjJHeOAKnsiMTqIWN3FUG7nVN4PIoqDHuOt3c
         HioqB5t9E9QXdTj/V2diCBdH61DmgM562LWyjG/Sz+Fo0kNkpZuPWKU5Xj7pwY9C9qAS
         i2kwBFKktYzdXODwIpth3QkRe8N2LgwfgDAYRu7MkAdmw0sj1+OS91+5ZW3Yly1mecaG
         jxkBK65uaz2PlfItJWo1Dbt5kb2QmGc4Mu0e63s9gd/AwK0hlV6OCLj/LxJ34bK8pVY6
         AyqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131617; x=1797736417; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tn6KAFrxqq6a1MXJgll2WHlDGKpec6jmVpVkO9Nsx9o=;
        b=E5T2pBH5ihDRlsEIzhnQGxI7q9T/jLxvD0/NcvnhHaX7op5WjRa3E7l533v1JfhId2
         wyWU5PnxXoIzw8lALMdGbRTsyrVKiMmpyvz8uxERIhpk8UWX73nCUz3kGXTCu3l9tVgy
         vCbGcgM86ijH764cf1j0INR0loCmAFWuPoTKemnUl9UsuF4k8NV6JiGGDSpA42Nt+3Ft
         a3d1PEL9NHTOWWC4DWUtzsL3Lwqp4woN5fOte1Pk1db7F2rdRa/sYXWJpccPCPx0sSwD
         QWwmblTvFmuSNBfjUm6OA0lx9b/t17HDVKjFwmdVpYoK53MEIWJntOnrZ1OkWXyg15Hx
         LfIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131617; x=1797736417;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tn6KAFrxqq6a1MXJgll2WHlDGKpec6jmVpVkO9Nsx9o=;
        b=x+ErX1l3Lcr4+XAqyPjPrg5ois/qij60pTBfmXpluTi1Dv1Bw/CJ9Q7PLJAgYN/+hI
         kdw1hrLRJ/BneWc9nl454s2XsvqYB0984BTK6ARxKR7tGiwlnt1IrxZuexv+PXb+dnfD
         k89sOYR+EDDUR3B8PG/7TiARrFsXcd1oJMaf28NUnTqudmaVWDKoLKu/Wzw6jfWLpimO
         FfoqYIf8ng20eTNtQIqtiXDmBur/DUGBIjDpLAINuGz86A1Eod23IqFvPnHou3h49GqC
         j3cgH/uEAjVzSskXQujNNjuyWITx6ebPstQRnlvzaTAzCJwcKGJWDvJNNmkHRqNciTNp
         v3Eg==
X-Forwarded-Encrypted: i=1; AL+hErGYtBMFpixz8Z8cG7oN3K87Mv8zE81w9cRhMOiojBS/3WW19Wye1CiC0zlyzOQqs8/eAgA5WRDl1Ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrIDIqUepI9SvGdnMs2t3OAJ8Hk8cCbXZBoayWXICSYuyvbmw0
	hQJ+Z1y5Gc9oGu6YqUL9M+xdEovNBRlXjqF65dO3BU8Z+s3h2rBiKtrHaEdAGVciJbmVWtsO8HI
	WQqIHQdUgXS0wd9o4qdDnmh9fXRMS8+iwYEtVozQ=
X-Gm-Gg: AZFdTZfab2ez5/fao22DZgpXr70ycAVbQ57SqG+6CFddWOoWKBBj1jgw+NHP4CUD4x0
	QZpKipiGii7gotlqEkQm2aqN3CLJozMT67P0s+rRK94bnMhif6gN5d/fxFnLeCAX4UteQIHQv14
	2qo6eiaKa0w8onEK2yqzf+9Wy55F3ymkYez6j8Mc2q8YApbCXgNNCtKcw/yFc9ePaM/jYKiS2cU
	2gsKFi6DXcENyX36uaGMcHg1o0w+Xm+0Cv3hMeFhBDKF0PkAZGsr2LHOuNRpkNivk4Fr6HZZxKC
	/0eQMGgb3/XJfsxLZhXNkOjucU+Cv0soV6qvyLjyWj92HVLqyw0gIfOQsXao0L+eP7CeQAG41wu
	3ul0uHY9fnej3A0Ay9b/3lmxvS7YTQ5Ug6k9oFVZ08BOnZGf9tBsb3iOGMZgNoh9gtlLEarDLDM
	THjreDBXoQ+rcT3wZfTyEhuwfaQVhqeDJCAMQfwVq9p0huXpEO
X-Received: by 2002:a05:6402:d6:b0:6bc:a8dc:54f0 with SMTP id
 4fb4d7f45d1cf-6c30683a4fdmr1388466a12.6.1797131616902; Sat, 12 Dec 2026
 19:13:36 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
 <20261212224350.30c6afde@jic23-hlaptop>
In-Reply-To: <20261212224350.30c6afde@jic23-hlaptop>
From: Carson White <carsonwhite060@gmail.com>
Date: Sun, 13 Dec 2026 12:13:24 +0900
X-Gm-Features: Aa3M54r-EPmmYTql8E-1wPrcZ7t_iTQyDA9Iw5koPiQ-0MYUT_1t8ngY1tpz4Wg
Message-ID: <CAMrKeeHMiZHMxzT-Uhzfunx8fJnneeETkrAH7fk1xD==HvNgUA@mail.gmail.com>
Subject: Re: [PATCH v2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
To: Jonathan Cameron <jic23@kernel.org>
Cc: peda@lysator.liu.se, linux-iio@vger.kernel.org, dlechner@baylibre.com, 
	nuno.sa@analog.com, andy@kernel.org, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan,

> Is this a bug you've hit, or the result of some analysis of the
> code?  That changes how quickly I might merge a fix.

I found it by tracing the offset read path during code review with
Coevon. I haven't seen a failure on hardware.

The 13 cases I mentioned in v2 ran in a standalone Clang harness.
I've since reproduced the problem in KUnit under QEMU on x86_64 and
i386. With a source scale of -1.5, a source offset of 1 and a rescaler
offset of 6, both the micro and nano cases return -11. With the fix
they return -3. A separate local test with a simulated IIO provider
also reproduced the error through iio_read_channel_offset().

> Please keep tests and code changes in separate patches.

I've split them so the fix can be backported on its own. All 58
existing iio-rescale cases pass with just the fix. With the new
tests, all 62 pass.

Sorry about the broken patch. I checked the raw v2 message and found
wrapped diff headers, lost tabs and a missing sign-off. I'll test the
round trip by sending the series to myself and applying the received
messages with git am before resubmitting.

Thanks,
Carson
