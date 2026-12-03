Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322916;
	b=PqyiXU8JVMJasvT1vQTkClfNEnig5jEsTjXzv20ZolVeSM4wWGDaGNBOh0ozndI9PWxv
	 Y9pt8iBG4SIfjFYfwaEQYxCNMpaYv4OhwWBUTCGCw5D4kEB/0X4103iN8FtJPtO1VoO3g
	 TJcrr5hnQqBPUh7yPgn82XhGrIyo28BBu3nuhnGeYkedncbDgyVhDLCR6++j9/LzsPuXo
	 7FZ4j4C6nVSCqR6nACGkuBTHt3YSSKVYlR8zw5O0UbObFDw+afXavpU5UO0xTun+2ehQr
	 3K7hiCUVBxnt1USTJjpRJal3+EuDs5uYGv7dvHpz6i8Oxuz0+GmXRrrTOmBCgWlTaJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
	b=hHwaI7cdd8cjFsFUDDlBhl0AVy2EAoC0SodtvFLxi9oc1/I2Vnbg2p/eVDWu1WgNIsR3
	 j8oovj/JaRCxESyon475VK85GiqcuYvFkPHBVSOocvthoeXykd9uP7aFCSiuyibiaB5uj
	 Q6XkReOv+IA1nAZyCZkmlEOqa6bwNwbyEqFFQkYe1EXtP/EMHReHAvc/ETJSF+q3t66R+
	 dKNlV5PSMJF32w9w8Nil1yh1keMe/KWqxnvBBwqtSY/EoDSGomZJBUfy/ARIzcQ0CvrI7
	 hIdpnIe/xFX4CyTNnNpZDBQia5EYmlHmRZoMyngEuJ+7p9yKLKFbweMdMufdKT1L5VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pN81JaKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B0B606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pN81JaKc
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so12633601fa.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322914; cv=none;
        d=google.com; s=arc-20260327;
        b=D+udu1EockGAUFKkcifbn49Y2qELi8QPbrx60y/i22TrCyPtgyizwuRFkigFKtmjGD
         T5S6sLJpY4xjtfIEDBQDCWyPESxTrdVyrWaa3v3wnczbIegarUpFsl5/cHBlmQWZuAw3
         F7yh1ePpsgizSwFolbiWO/G7wfyu4P+DjdS67X16nzpjJsO/WZ4BdzUvn/A2aZnuRGGL
         fXvx6C2uLgpmRA4XwAD9LSzaPGelfXbCjT+ai03TRgcN7S/nSawfNHJx7I+8DJbmKhlv
         ajWjADvLodX9o+nh4Pz4Ck18OBoz8XauxrC1+lLTQFLHlCtXFJlrz2laNV9HvionBeh0
         gmxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        fh=MBDm9GA7+bNnrYtWr4k8XDeeVGYASS+nhJQo2BYEwac=;
        b=Xm9xbeuX832bIkt1hAVHi6vrpPs202HfUKk1DoKDV/bNcgwM8FyrZw32YTeyTvPnCN
         e6/CFwCCskb2pFmA1nMIdrFOHlrUqP+zz4Q1SvEhlxKfm3mrJoZz3Mn6z9+YEuyL8+iZ
         ypIKkaCIsw01uAaXREujOajQRTEOz1aOSGcoMkpXVPAGr05u4wOQZuzwx0mCcx3Aqa1z
         0aB6QuUXZq0lov1SwMGRnuOf8PJI2XZG/JnzBobJztqP/zmyEarDUbh8e6bxQ5DTW+SF
         SfVN6NrIxB63xk4Ulf/X2GthapGZW5lwjOFVGNxECTsuJ+uBLobJxGQG45o1BusZHzU+
         PLjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322914; x=1796927714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=pN81JaKcIuKXeAxe0jVxTJ8JAGaeFaN7DlQt+OYf8s1WmNUNQrjdTXjdpn+1LLy3OF
         lNFucuSZHSVAZs/YkENg78EHOlF2xGjZ7V80BL/Z4aj/3UqKxYJ06uOEaX233B8aJSTj
         EINElX7uhIDhIF+hd38Omt4593QrxO1CtFe9AR5qWtgbWB4RIvcW5v3vsxsvNOqxaQmg
         0RFsDiRxwGxQhHH0AK3xQy2SrmNmz4TzBdrKw5kRAEAwDJg8DNnb+4jMv7YWFtHaSVZu
         P1t7OJhSOL4Huvrc9wQH6pKz2lQ6f/IvFzY91FPmb9gy8EgWkXJlLHoBJz1SLiLSNOoW
         fPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322914; x=1796927714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=X6cYRvyjKc6pY0brmvqRAb9rpwO60TFQ//SAe1R2jw+Uqjq9qMBzVz5IKs6q1YgRV+
         SUfNklNkrhj3IOYUMZuWr8xQmU0kfeg3H3/iDXzEdPgccKzFmY1Xx3zAXtGXSq7F03sO
         Jl6B6csI3ixpqET1P1/8yCn5oazv904t0DVCUz4SkMctfdV4ayBelmlk1G3Vyo+Mlr0O
         jKB2U7A9WNEKORrgjsnIsFfGED84T04gshKGKb/VXg/CSI+F5vSKiqkASl9TPTIEs0DO
         ijOaMtijj/l7/TzLUDtfM2/EkmLWrHVxHuFrlki7dlhVvAr4SYuLwK81UB7Ir56Zf/FV
         0dBQ==
X-Forwarded-Encrypted: i=1; AL+hErECGVPGXvUQWbxkT6kQu5s3S/Tix7w16x+L/pYVvCowyNcrTq3NAPd3xLEmzirFURKPb2cs+mHC8Ds=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4GgQkW/hZc5irR537wCec5LdLjmFQa+TftqGNb/dLN2UqRaHK
	IViWvlAKuqBQKVFu+GJZk1gAornVTNfqw5BMdHcn9WTGgO+sMBKgJSX95M3PW0BnyHuZKRPSfAz
	ki0pCkuX0FUNnS/SjwkTKsDhVpFMo/Z0=
X-Gm-Gg: AZFdTZfOd/1JQ5qOx82yKVaVlBjR7NABt9JGHqqLQxaMPMqvGgnubNuwbhpdM01ccOr
	OL5YgGqeHaIHM5khgLFVCv+brBKozMiuapsIL61ExxpbWRHUw+4PvuMr91BFk3x04HLeJQXDfvv
	WqfVNdMJfsBEOVfPYcn3mnVJ/q5p56yzJYt3O48yrxLbYvMgopCHzV9AGx+SLvURR/TiRIVby+a
	1Z5I4QWmrOerl4d3HOAxGpmDzAW+Yen9Eflpy3ZLMnLDybqzhU7/ETLrDNcpO3VIa45SSLtNZvw
	2CMcXwigZ7id2uGlvK6YplFO3eoIhuwO7BGNcMHVoaKXG98PVMc2wos7M/GYzwtFBvMQ8xArZae
	13L59YK/sxgK5FiPDATBDQU3tXUp8UMh5lO8/Lj6jeO9yBEGwTfyV12XHh7nTxeeui23Memwj6O
	6S99adMioRRtqNDZqIawqzjOGgCw==
X-Received: by 2002:a05:6512:3f04:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c37988e932mr784130e87.5.1796322914022; Thu, 03 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119134041.16611-1-festevam@gmail.com> <20261121231726.71aa1aba@jic23-hlaptop>
 <CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com> <20261129005010.6379977d@jic23-hlaptop>
In-Reply-To: <20261129005010.6379977d@jic23-hlaptop>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 3 Dec 2026 15:35:00 -0300
X-Gm-Features: Aa3M54qV4dbWWHugSoHGlnql49uy19Y8K8ix-0R2q97zouy9puTPj1fF76xlJ4A
Message-ID: <CAOMZO5BZqPFPStRwC2TpnjKjoj1s-svhr0Uaxh7hh2RiEWGTJQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] dt-bindings: mfd: mxs-lradc: Fix interrupt order
To: Jonathan Cameron <jic23@kernel.org>
Cc: lee@kernel.org, maz@kernel.org, andy@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, crofts@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Sat, Nov 28, 2026 at 9:50=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:

> I'm assuming there will be a v6 given other feedback.

I sent v6 with only the two mfd patches (3/4 and 4/4 on v5).

Patch 3/4 failed to apply against the latest codebase, so I rebased it
against linux-next, and now it applies successfully.
