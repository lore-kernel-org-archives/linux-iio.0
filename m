Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317635;
	b=awrs7szNo8MREIVdnSXSrecS8Y/WVh+jkUdzeGUdQuGis6tpwFlq8nyzhy+shAmuHZhJ
	 KepKwptc7qZgATFmg+aEMCFO733PmvLN5eSu4P2Hn4Ppqzy/z3ELtJMr3zQmE0/0tVi47
	 jvd0ISW1I8gyF2W8DsUI2OVQBhV30/N9aEHeqH65SNa/s6qJ+uN+xS7HsHHd2GvoX1AE8
	 p1zZfsSVsyH8oWkqeNeNy2TI2f+dncw6mHOI0o5M3h/dT18rPPsllK2u9Vn9bRLFN2TB6
	 qKcaUyzsOJm+f4/ZKjlwh4cv8GgVMd0j5Cp9f+IWqhXddvq7qX+7v33rwzWv7q3nOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=qWu2o956O3rNs2z2vdC2B+Kp1Om/gsAzsGWN83Ga/sQ=;
	b=MQ3ziLASqQfGrDDH9uNjDZvkT+RYerg22Br12UOv52gGFXwCk+MsLBqpkqU5Dml2Q4zH
	 DrpGQkCaAKB2acajlgzH2cUU5Q49mSNCvVKA+FUzD04c/FGTi3jBNfK7VppyCpj6HVn75
	 qp3/FbpUqXY92t+Tv/uZZXfClUrwJCiGkcbFuC7mgVn1I/HptSq0zcC7lykl+5RvF3oSA
	 3PwD0f/NZOtawJq1D8KUNXcCT/Sqv9O248frOUWbBc5bt3WSUrd851FfGC/WTBGGxTio+
	 EcFr0ArDfLDF6wA6iAcD1vDtoXDWd/HNUTX9Ns/TyK2sVoAP6Vi81RErt2okQRmoN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzJVvGG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267EE606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzJVvGG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328AB1F0089B;
	Thu,  3 Dec 2026 17:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317634;
	bh=qWu2o956O3rNs2z2vdC2B+Kp1Om/gsAzsGWN83Ga/sQ=;
	h=From:To:Cc:Subject:Date;
	b=SzJVvGG9oPbrQnY7kKDJG6r9pHm82OQSF3CCpxqO2FPfEWWXXNRGH3Q81mvlJXmWR
	 eriRNwvlT+KP1FxMPTKx07HdlrF09Vt9DIFgZBlarZ28esrUbBat38IEUHhPHvCmMW
	 iVB98/t5UBagi+vVA8YY3oszhhOxzSZQfZz4IrSJccnQ8b+AY4tkkroz3Ud5ml648N
	 y18cOJV5i9SxrALU59ybc7KVel6kOtpxVsZ+hWUWaraS8xcagdI80rSOINEu/bpq4v
	 9XUaOG2fo6gjLvyN02cvKmsWCWT4SGqpmaY9XXqxrhSEyjGuJTFkJ9fYopEkbFrWRT
	 EPCiIsOySqOfA==
From: William Breathitt Gray <wbg@kernel.org>
To: gregkh@linuxfoundation.org
Cc: William Breathitt Gray <wbg@kernel.org>,
	linux-iio@vger.kernel.org
Subject: [GIT PULL] Counter updates for 7.5
Date: Thu,  3 Dec 2026 12:07:05 -0500
Message-ID: <20261203170706.631938-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1191; i=wbg@kernel.org; h=from:subject; bh=IcLA2vzierFz/6TZUyypWjzc8GcT9ySVJBGurcfDm8U=; b=kA0DAAoWtUhWyr4SIysByyZiAGsRoZ2j+yYjYVT1EEuKu8v44VOUmyKXDgOFAIcW/2zWR51j3 Ih1BAAWCgAdFiEEjTfN3eDSJSj46J+2tUhWyr4SIysFAmsRoZ0ACgkQtUhWyr4SIysw5gD+IZPv 5XduChXS9dWVfJrHiE99GQpEBmxA2GU1sLIrX28BAKULRT8x6k+zF6l1JpDDBYKFfFO7q5p4ZpS LeUXOSBEE
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git tags/counter-updates-for-7.5

for you to fetch changes up to 5d556e7daefdce1c418fcc3d7fd3b0edaa400e3f:

  counter: ti-ecap-capture: use regmap_assign_bits() for conditional set/clear (2026-11-04 13:45:54 -0500)

----------------------------------------------------------------
Counter updates for 7.5

Update MAINTAINERS files to reflect microchip-tcb-capture and
ftm-quaddec as orphaned. Consolidate conditional logic in
ecap_cnt_pol_write() by utilizing regmap_assign_bits().

----------------------------------------------------------------
Peng Fan (1):
      counter: ti-ecap-capture: use regmap_assign_bits() for conditional set/clear

William Breathitt Gray (2):
      MAINTAINERS: Mark microchip-tcb-capture driver as orphaned
      MAINTAINERS: Mark ftm-quaddec driver as orphaned

 MAINTAINERS                       | 6 ++----
 drivers/counter/ti-ecap-capture.c | 6 ++----
 2 files changed, 4 insertions(+), 8 deletions(-)
