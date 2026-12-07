Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652951;
	b=oHEtxtu9l1HzBjQijImF8qwyvT+yPpXs3ylX6TzY0Rb9tZhDBdtqHPwkakF8ms2awGJi
	 P4fKTJweNl2J6FDq0ZKuzhROQy83KdtTbA27Hhid3pUFuHt+5g/SxoYXf1qpPtGuOxXez
	 eyDUYV4G2tTHsfnlGtCzMcr06aSy8z/0yQpSsqSfrkXRGrpx7uI+vkuSQxrODnUzyqYkk
	 whdW0A0jPgnBHW2I7I+++eDuID8Uxuk/TkKCOQvPJxjqTA4112YoPnb5VmY2BsCykL6Bn
	 Uvv9j12L96K2mohUHrU73VJR1lczMujxH2p/fc7jRSzIVFCkWSpJYdUJ9FaMBWljTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652951;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zNszuDuhuVUtkRAQ54wE71CFHs4DJq3W7GogNq0BgWo=;
	b=lFfleAFTqgcFxR8hPWsLpOv4HVptkf6bnl56jsRP3voeYpS3d3nwKjMlQUD/E9FQ+wfb
	 Rr/WQ2WslS0TDNIJND16HovfVfLM2QDmOUhZnZwkje1YRewgEU49Rwjz8oOlzGXtRTMFg
	 PQ3ZZB5DWg00K8fjla+RUeNkR9ytFDxkc1MaPgbhTDZ2lIOCpYjrW6tWtATXIYdFsryqD
	 YWckVqx+I069nHM6qZ6MHiAm4uEaqFtBfbKrwURmAfbJWNfYy1kgIoywIHB4Wt6b47vmV
	 L5hLn/NBDh3Mj9EwGYx248VXiqy9xAJpgyVclxOwiwoj5ghQx2vQ1VAq0QvoDt4PZAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=TcX01Lcs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rzgxQPj4;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D3D606A324
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 14:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D3D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=TcX01Lcs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rzgxQPj4
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id B3B431300B60
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:15:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 09:15:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796652948; x=1796656548; bh=zNszuDuhuV
	UtkRAQ54wE71CFHs4DJq3W7GogNq0BgWo=; b=TcX01LcsLRAIHCNUFInyADAh2D
	yL+CJOl7GnutlPJS1bnBGq2canolsIs2UqQuAkEOIM+HqZITFzjlUW7aM+/4WFWz
	v8AUBsZESpXZnRqoVbWoCO0QiRbHD2nlsVGgvIvK8485R50Rqa2RRbJB3HZ8HGgt
	Pn66l4pa2QKkwvO5VVfbvbM/elPFQQ9dpQzkcvYZzX9NS70NWG9N+ZRdpOdWsPd1
	qqfvK1bwr0nNO6HAuUHneoFQBvGZ1GQDBiDZTqgh+dyHCKoE7VzXjdKfPq1b4EPb
	0ntkRYp8sxovn9o+BflyQSoCPuZHhW6AXeWddEFZ+nv/kj0xFOM85ZW+iU+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796652948; x=1796656548; bh=zNszuDuhuVUtkRAQ54wE71CFHs4DJq3W7Go
	gNq0BgWo=; b=rzgxQPj42JQHGSBmaBLccNrWsL2On97oDLns4sz1eFy8MPsD/4v
	OD/zruMrnUrEJdZkQHDQ+N8B5gv+kkJ2rUGLh8dUyco4Hpc21gR0Xd8QvtTQnxy7
	O7P5v8RFefPxMtqXnj737ikRsXjlZcY7ZXx1O36GkTYCnZTWj4V2Lo0QvnEDdXqd
	8AE1V8U0uDyWEPi1LogNLpEvhnbuuYO1EqPmWk0zDi66Kke3urFVQi9pUL8Y7pzR
	D+Ec5/i4Svi7Yxy6ATtOKSXDvaMtazycXOwCwys8hOMW3Cljmis2Bd9dpQ38vz9+
	5nhp5wpAUX5Ld9Xzhir1ZK3h6V6pVPzfUCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796652948; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:O4fJVRZKttJjmH2XphV89G7TmyTp/avLE44q4WPoQjd65us
	FIOtOWGZtWTkehN5RKEP+I/j5mWTOPFNPbw4KU3IiYJmLm5D0ERHLaeSoJDLGjvk
	6iPfBFFz1GuABZIq6sROea+WzKt9irRLLrOT99Im0KyYjAS8rUgeLa9qvMpuG7oN
	HS6pe1yb9YyFQJjAkDyZC9XtB+WO5VJOXewKmytoNirbwxz7zY52pguA7qJs4P8T
	0jbk+Gn+kwHKEAugBHhacxXm+8FkBjOnYxVYu4u26o/tCEKsiB9Mc95sho7Plopr
	Ef16whWlZBs93rVTWGcodsgheDG061EJPdWuNOA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:0XIpQvye8hbxujWN7jgDvCwI+6220bGpP7PY9OlxHtQ=:31DPwaCiESJHuMdqMuVnK+KNBaDCR3FY0A6DI0VlvSY=;
X-ME-Sender: <xms:lL8Wa5qLdqC1LizEVqm8qK--xwWe8XA2LWEDEDr4nwfgBH0_Mr9nZg>
    <xme:lL8Wa1rqxoZst-oi4Y9CZ16b0Lo5I-2Ngtr8zH-plvNdsQQYGjhsWtAJ3vnIrGymW
    5OF_hOi6yaJdGUug7eDS9OloWhj4MTrzckCWF70Xd1J7U6FfWJZzxYT>
X-ME-Received: <xmr:lL8Wa80ydVgY5yfDbpSsCTU8u-i256CMGUss1j7eCLwzgM7ihdjs8GXR8nDTbfNpS3TtvaIwAUIZcp7ZnjeJsuap_04ealeLkf2r-qQ>
X-ME-Proxy-Cause: dmFkZTEOkaHSLV0PDmcT8XBm3eiSVfelU4K8Ods5qFp+rYrtQyJulP2GFx7AvOc57ZsePe
    ejewXVPK+co3zzJcCHkkZyckt5XHu7Nwduc5pgnCZPqeRYK+Uuy8qlFiWKhKkgx7LA3l/b
    ZuQMDKFdFuBW/l50K8iVWpfMN7xahc0Shj9hB+UUmgGSD2HyO0ppvbqT36cOrMvEUfYUBO
    UEGCmGQtnmhu6DJP7Q4SNV2JxET+Xm95fADrLcFOTzNLEQ+6vQu9XbDNxln2ZHsvBjtsuj
    Ne0GSs0QNTFonQrhSowWpExPoI26fpP63ArZD5O+Ypdzyo3SXDnXErmocoz2GN2T44GFPG
    MXdKv1ND3OMYpflq+7ykLuGwQ68Z/i4vS1cNKNaEtMlfyU29/2F1wrwu23fk4L+sL4We9V
    QhNMsyHMqLnGi20mlan30wKmqSRn8nyLilo7A1bUPMLwkRuyUOkQajVHaZt52c9kSwRn8a
    KLQAsJC3E6S2ACAQDK7MRGy7ssSiMxE5ZOncYvogtG6hCZDNfEhym4vnlX41ifDJw78hrN
    rWa36/9PBFufhDtefK0ghXNOwmhSoGeL15ztGHlBqx7Gpzzz6wEFv6zlJWVh9OCQFxfIy1
    uDRMlC8O+TT6ZywB79ggYGOd36H7QPf/3v5v1jhvTTBsKe7mI4iMd4xMe10A
X-ME-Proxy: <xmx:lL8WazHNPnFyRMN3-hoPQoFnk83cuVimwtRCbBfvlnElEXvARyLWpg>
    <xmx:lL8Wa3G0Bs5h9lUMU3rH1eCpIrzhxhztCnLCb3VMTAOHMwK5wPyMKQ>
    <xmx:lL8Wa2462EeMBPYQIqN2IOoQIr-p6kxPcws2BhBUt57GzH2e9x1THg>
    <xmx:lL8Wa8yJFaSkyHNG8UNgV0F9TAl3wT31ERZ0T10DrS915xvbzG5EJg>
    <xmx:lL8Wa626_sD7biELQI0RDKljkz5qnFsLiDCGv1-chsqvPaRWK7a8NSC9>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:15:45 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v2 0/2] iio: adc: ina2xx: Fix capture thread delay math
Date: Mon,  7 Dec 2026 22:14:39 +0800
Message-ID: <20261207141441.7488-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Fix two delay calculation bugs in ina2xx_capture_thread() that can
stall the capture thread and hang buffer teardown.

Changes in v2:
- Split into two patches and shorten commit messages.
- Explain and add an inline comment for halving short sampling periods.
- Drop v1 Reviewed-by tag due to splitting the patch.

Link: https://lore.kernel.org/linux-iio/20261201172037.107305-1-yuti@eastwillow.dev/

Yu-Ti Kuo (2):
  iio: adc: ina2xx: Fix 32-bit overflow in delay
  iio: adc: ina2xx: Avoid negative sync poll delay

 drivers/iio/adc/ina2xx-adc.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)


base-commit: 2491ffb7ce9661fca8ecd40c74dd3e0e8dcef646
-- 
2.53.0

