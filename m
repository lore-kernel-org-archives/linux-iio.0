Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665940;
	b=2CsXulqhmM2JrRGZdtXI/B0qN444+rvXInCgC7epGMB7sivZaZ7V1fhaIYHCtx55sBOU
	 PG/xrQ2vhAlS2LbZxM+HMsLt3m/i9otbCxwPRDMHNvi8BlinGgMQ4Q+aDPW9LN8zJBTqo
	 04tFSKDb0Xq5wd/OQa7w0AYlttMWsNMt44PvYZ4Vmk/Pylbp3UyUqHTpvdiyPg6Nnsixs
	 ILukKh/GO4z20DyGf9nQ6DjYA3MHsOxM7ghn9u8FteKUBIXdCXiUn+E2ZDVLBHGcsVRVw
	 RCA75ok+lBYpnw8cHnPNFwv5OaaokSAA6BzxBfW+ub8YE+9Wk1qKJsBB2I+Xw0SDHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665940;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=p9M/Fj7+b3cbba9Jq5vLg47feWQE+n/O9GvJg07bZP0=;
	b=0hG1xX7h8x9cDa0o8jdNhoDyY9ioxQOKNLBS4Cf+75JztJUYHTsx3HBsraOAY3Yhq2+5
	 unXvtaSl/C8wEmVfzOrJWhODkwPWScKcYQP3YwNpI1SpjU9vFNCaqaaglTxS+TUsp50qC
	 1j9ULI56D18dTRyYZ1lG751ylRupRHCykNBlKnzq7mK+3zr22C7RQuaMNWKhDEu+toUyc
	 5l27PRcVHNwJJa6MRwQZnIRgyIyDHrXjPxLbUH3Q1/VIvKtCv0xBMz6zNwuEZjjQV7Nct
	 pQxsw0pNMkiD5g2JaNsKIstsKUtkj1xLokMEN4WQmtfrjezPdPaQ7elfJDr6F6dsIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=ep+jZGox;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Hf7t+zA3;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D6E606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 07:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=ep+jZGox;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Hf7t+zA3
DKIM-Signature: a=rsa-sha256; b=ep+jZGoxLp/tKJMDD+xXjW7CYI5biwHD4c/5dj17rku3CEJoo2hwLCu9aeLbGYbt6Gu4fmcTV9f9EBo6EuHZ81nEotVdjTGb29RIf40IBgaiu12yjOs5SznImSAzXgUxct4V0NDzOat1uGi7ee1eXJiotFHlrB+IxVEmeAitUHyUHnDDcyk3zM71FBD5b6opNHggd7sDNCcjr81j4mfpccb5gfu83aQme9c6GzF82UXtw66sPAp4e/06yCmZwnSfnZJjXJ2s47vms3vtRuIsMZzbkxhiS5byBCXwdIa4SrTjOzaXkoGWSHOl357o0sxYIMe3n7X5QeXEKSvRtX5ydA==; s=purelymail3; d=jakkapong.dev; v=1; bh=wpjEkPpqnOozi4uFBoME7hy35rO6uTR7TihhkpFLB8c=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Hf7t+zA32eqURNKdt0t7OlzCDf6gGXOPKZ1ELyZKv2dtgAuM/yHqH6sbp6n/cVIuX1cDtVH9TKK7BLc7AflNY9MKIuDYpmikzOc6VdkBneFUtC694ytejJMFJcGQKA715GJKRQOeHqxoqw1ouy4HoZ+Jm/++fDfEldFgUSkFz9Ju5laQBcOsB5LuBGWl/B4v2Fxr9Fp5Fxim8tZOUvIoRCA9ptshr9/6GbJvwz46UrwytiP/knX5okwj0P7vOJCNgvYNXN8HJi3LZB0/0VsRil7+JHlnhWeBhnIVBtg0gl8OB8Zuzdhk9E4Qh7qvb44Jpnm0wz4b1EnANm2uOFzScQ==; s=purelymail3; d=purelymail.com; v=1; bh=wpjEkPpqnOozi4uFBoME7hy35rO6uTR7TihhkpFLB8c=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1312071283;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 07:38:57 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	josua@solid-run.com,
	architanant5@gmail.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 0/2] iio: adc: ti-ads1015: Add TLA2021 support
Date: Sat, 19 Dec 2026 14:38:37 +0700
Message-ID: <20261219073839.8387-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

ti,tla2021 is in the ti,ads1015 binding and used by cn9132-clearfog.dts,
but the driver does not know it, so the ADC is never probed.

The TLA2021 has a single channel and a fixed full-scale range. Patch 1
makes the driver use the chip's channel count and patch 2 adds the chip.

Build-tested only; not tested on hardware.

Archit Anant's ti-ads1015 cleanup series (v7) overlaps in one place, the
"ti,gain" check in patch 2. The conflict is trivial and I can rebase if
that series goes in first.

Changes in v2:
- rename no_pga to has_pga and set it on the other chips (Andy)
- say in the commit message that the driver has no entry for the
  compatible

v1: https://lore.kernel.org/all/20261208100657.76724-1-me@jakkapong.dev

Jakkapong Saksrisuwan (2):
  iio: adc: ti-ads1015: Use the chip's channel count
  iio: adc: ti-ads1015: Add support for TLA2021

 drivers/iio/adc/ti-ads1015.c | 39 ++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

