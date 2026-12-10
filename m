Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906563;
	b=16L/aMPj6n/vcTub/G0T9z4dpQctTpCMpYr8pIMUnOl0R++UgTSbXaFyJ5FF5bRatv5L
	 wVSsh2IRiKm9blIXywq4BAfJQRONfywZag0eq9XL1dXWvzhNMWVxRqkZYTuXcIhFuiUNd
	 YnfAa1raNBC6oX557NCMZmG+xJn/O3WFCs8dCIlMl0nvCvFEJ2ca2IfWrXAyMz/+KZ0Ed
	 uEUijKcEGjWYNjGOzBYO3HVSUBZsKIy7IeC2VX9BeBUY9bgbQbzwIht54XDlwwClFTrTU
	 VOZ/2B4o2c4CCdXkJOz5s6ayQRHW2DDD48w5ikbgMdeK3zyBSCdlQWRKcSrEFep961A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906563;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XvqRLP4SNMc38hwz0MgtIihQxS4Eqg83ZmC+odClLLk=;
	b=i0g9aEZrJ+RN1yAXCCfwvSPs5FlIOMLN/pPgV/b4nntXPmppbPolu/9riEQDXfH7bwUT
	 CUbAqWdk4aDXAYsz3q1/VkqGODl+acJVgW3Unn+fYOUlF9K5Dpfo/ssUpaGKAqcvGddXD
	 GaU3ViFId7xfHS0/PIQ4eZsxaRFT642Ma+Be0lMW1cGEfEO/JldXegdDjafKQr4esphSD
	 DpxW/4cq9B4OCQVHTNFFoBC8LxelHLWadPeKhsh6aEZmP8Q0c0oBqOYe5V6ZC4c8s1UVe
	 C+2Mk6tt2KMmgmMbKieFSLyNmBtVNOU0Lpa+AYQVrclWZ4sDLzPtCdQzcPrLdL1H77w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPikKPxa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C293606A31A;
	Thu, 10 Dec 2026 12:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPikKPxa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796906563;
	b=2lnHqUMfopaGWtTqrMGgDDB0DEZOkOiScBuGJFjNbl0cUqUuOcPsG32+mRxGkzyqcOma
	 mXMpU23Nzasn4o87pI+ivlXC7JJnUSF/vZZVB2HnQHJQzX1UBSUqm/oAl3s4zzpn5TS6N
	 yTnMsfZ6DWAz/xU0zFnO82stSp009mze/A48/BPWcMaFB4SJj9Uq2VgAizWLxiwWRf7hp
	 ZJ3pgshlX7snDLKnATlM1N8dMilHcF6f9YlR/HQN0DK8ZUP3DcngNLDhDrHKGQJPmyccG
	 7XB+WRaiPrqgRYRNE9yDgQhoO6vRcimWqiAfq0pglWuG3hIFGAWHRCCCT+0+OQoN9dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906563;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XvqRLP4SNMc38hwz0MgtIihQxS4Eqg83ZmC+odClLLk=;
	b=2R/BMR0RRREqTlnxtStPzheQM+r5sHF7FQgjBkO2n18k49RB3hCsQ9vgPgOw19quFx/+
	 i86TfHYGZJO4EoQ8hCaOD1JzyFftf1pW5KJeyqdC/F89ZzeqFnef2Gz2h6FFrvpGwI3ob
	 2Mwa+BugyQ9qIR7DdBEZVAzBE3dlIvK6+x7O0k0TG52gZ6uXbup9e047Ptp5b3/ELvbwe
	 bbRWwtFlWq5TJjdnvj1KRgYSGvLPPMubOrX0mQ99im75TQHgxSwREI1giOCNWAy8J1zSo
	 DA1I5L6cI4twBd2EJpOaVA37oa7LM9L4SMb0aw/E9S4ZDhIYef+5XUwdSR1qvXDjM3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9112E1F00A04;
	Thu, 10 Dec 2026 12:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906563;
	bh=XvqRLP4SNMc38hwz0MgtIihQxS4Eqg83ZmC+odClLLk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cPikKPxaY/XYZ9Vb2FHLzhl8VH8VItlKlftOl/FMuNWTbCBqqmYplxbrrjNTH1nqo
	 x/76JskChEQguRlJV3KuAIybGzeOWQ1pX6mEHolNqK9Nbt6bsBSQgAhJSiTvj8Xu0k
	 RZ3wQXjwPCMPvf948ITtv3M1copHYxbuMtSJFzypahceC/eAnT6nVogpOuEAWKjPRV
	 euFDBmHSvyIhx9joxgJRJp2YOFjpFekRWhoEvBxOCX9Oh3TJd3wNqzxspuYZ6fURyu
	 wyBrpmePeD8H3RJahtuEj/Ba4Pw66Xn1o5h7iVj7uJXRiwL7Okt9DIk5fNNilI1OXf
	 sbqmKqThUd8mA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E28AE52021;
	Thu, 10 Dec 2026 12:42:41 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH 0/2] iio: light: Disable runtime PM if
 iio_device_register() fails
Date: Thu, 10 Dec 2026 12:42:39 +0000
Message-Id: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAECeGmsC/yXMTQqAIBBA4avErBtQF0pdJVqUjTXRH1oRhHfPa
 vkt3rshkGcKUGY3eDo58LokyDwDOzRLT8hdMiihtFRSIPOKE/fDjn6b0ejONFq4QhqC1GyeHF/
 fr6p/h6Mdye7vBGJ8AD32hXRxAAAA
X-Change-ID: 20261210-iio-light-rpm-76d7a60f917e
To: jic23@kernel.org
Cc: sozdayvek@gmail.com, dlechner@baylibre.com, andy@kernel.org, 
 nuno.sa@analog.com, linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796906560; l=1334;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=5yQRWn57dm/b0YMlUcLGRB5rCfSA9shcPwz26Ir3u9k=;
 b=w8D+1jd2lChVoBX/TGrve7njNE1cJDu6uBGNccLJ8dvwShl3PTLgecbsJ2dRg7OEc1uHHrzym
 OBM52pF++rEC+e5415jLCe/dF80oy8pSylx6CJ8yJrKAj2lU0V+idt/
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

isl29028 and us5182d enable runtime PM and then register the IIO
device. If the registration fails, probe returns with runtime PM still
enabled, which can cause an unbalanced pm_runtime_enable() warning or
make a subsequent probe fail. Both patches disable it again, like the
remove() callbacks do.

Stepan Ionichev previously proposed converting these drivers to
devm_pm_runtime_enable() to fix the same probe error paths [1][2].
Jonathan asked for more work there to avoid mixing devm and goto based
cleanup, and there has been no new version since. This series keeps the existing manual runtime PM
management and only adds the missing cleanup on registration failure.

[1] https://lore.kernel.org/all/184ef63b17643278dde6b9c15a9d6d1defd9d7c1.1780050609.git.sozdayvek@gmail.com/
[2] https://lore.kernel.org/all/ba9abb34df8a0b16015817c44bd4a22d53d2c065.1780051096.git.sozdayvek@gmail.com/

Found with a static analysis tool and checked by hand. Compile tested
on x86_64 (W=1); I don't have the hardware.

---
Suyuan Wang (2):
      iio: light: isl29028: Disable runtime PM if iio_device_register() fails
      iio: light: us5182d: Disable runtime PM if iio_device_register() fails

 drivers/iio/light/isl29028.c | 1 +
 drivers/iio/light/us5182d.c  | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)


