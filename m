Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797207602;
	b=cFuj/qJEAmpbjlm8c+7vIs5i8oFpb0oGv1L6NA6SXRa/Jg/Q3vSkqeNgOSFnvNWTJ1Xh
	 HX/gShmF2/599N44VM7Pebjt2ejQBRTDCm+KOWbC+bulwA2m9kcenupNB7HkGSCw8FZAU
	 Li9CFyhMgweP4yRsUu1SereJxifI5GCZvglxabQWtF0QKktM9qABzhoEy0bKyFMbtnWR/
	 CxUZ9zHWwMFz6SPPzfadt+ZmGOtd53yj/SBofNGh0WR4SyFg810+L/MPdcKePo80YTKbP
	 tvl59mc0gCjVMbC2Z3+vQVkBDufwQ/3eGiLwAGQLOzyxr8gfgwZW/Z3/uPEUrN/XXYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jPfVceim39xDtD02QHJUP0UA66uH1uEAwUST/jrEkaQ=;
	b=0xZiP9tjxhfpn9ruz8hwEpM3VxN28NzgoTpkm9/UlC6XVoTVXvG1l6OLg1li0v/3Tx6A
	 ahsKvXegSYr41EsNE0ReEXrYTHOxdQlaaJFEep2LCDW7r52iuge3kN7Nozu8qR8jpIkYj
	 /Bqzd9LLSAbm5zkCxqEerXq24JkYdbcCvtG85IgMKC67tcbHZrsqUyVseAx5aebOoH4Te
	 F4h+2d0DOE8xuuyAXYU4d4Q0kObjJTepEWADfXbcUqjkac+16Ua0mE1RFEE2dR+Asiudd
	 xrfiQLOJWkZiS+TYMEKCPIowC28kMLz5hCHKroPlsq/4FDwhUFZqedvIm40KFrsc06w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAV7XAxr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ED2606A32D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 00:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAV7XAxr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797207602;
	b=nuUBSVsLJBEzpTW9DueFX7vhYms5FUywA9G8iBVA5hi2EzwLig57cz0LWcpmw+j2QAht
	 as2lWPtXqqWtXpb7CSI4CaOu6EtD37Dv/lSIUR32dqLhrhNTgKqlhd17qwfYSxrAdd+a0
	 xkxJW0TC6NfhXSQOnPnP9vwYqfFsUGBV3H5/YbMBsS3EzQ1cXs+xbntm2S+404zCKPc53
	 6yUUzoq1KtHl6NnEoPPfS5k/TkBhjb7Wrh6+dOJ9FvXwpTo2qQFds7iRuw09MKNxhJf6N
	 RTj7e77ZsbMR3NEuIQUvrbeBF3i07EDpOHKowY+91tSAtrZn8GeXF2cDcAnSVg6Zjxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jPfVceim39xDtD02QHJUP0UA66uH1uEAwUST/jrEkaQ=;
	b=02qvZd4VOREGdUXclct0W/kkVEm0OGt4QORuFK/8wdmAnoFZEvGGx/2zbHhZxNElInL+
	 FJ0JY/0WIgYgosHYyJd60Nq2gwLwyrvLnhkzAeR3QxCm53P+Uf3/tGlJ9mKxR1mMvZRWO
	 dn2WCNY2XiQ8I60hIFWJ9rqM3xwVfka9NIjoOixtPj9EUKQvGjBv7M6gvcYDCK4H0Ux9Y
	 dRuModKVPbJ3mJOBsesMbWTpOj2f9CWyCAD/F6btPdXGzXs9hAwvG/RIx3uIGrt2jM3mw
	 JgqKnwkultGjxMRCPDvcjnvLvXx1vRN9vlxfKL0iCdwYFafgJ/oi2iSF19CGO9h4i/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E01AA1F01563;
	Mon, 14 Dec 2026 00:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207601;
	bh=jPfVceim39xDtD02QHJUP0UA66uH1uEAwUST/jrEkaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WAV7XAxr5RjaFaxCPbCjgN8obZ2QX8a/d1SLqZ4ImXBkev8q1HUihKTazTc1PwXXR
	 WZzsoas1+x/vKNfiYArHHKsOT9IdYKVtirPSvFTJMamurDXPxd1Io+JO1HddF0qzvJ
	 qigl77wed5Oc+b0OpPotU1Jb+6x+LS9CAF9yo/JpX44Cr32MWHfTZaiuZT8JEMO83J
	 n6SHlRGmPFgsqDtqAFk0FIU0cmXMAyB1Li3/FERwfyUkFJdPTKP7A2vh2L4enRNfEJ
	 ZN8+IJfqB3aQ/c1GRr/z+1U/9AcKAj/+0jQ3aFGV9huuw2GdYrj/9aFelHMQeRmxCI
	 OzBDqPJZod+KQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67FA0537CA;
	Mon, 14 Dec 2026 00:20:00 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 13 Dec 2026 18:20:00 -0600
Subject: [PATCH v2 1/2] iio: temperature: mlx90632: Reject zero emissivity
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
Message-Id: <20261213-kbug-l2491-v2-1-2f19634095d2@illinois.edu>
References: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
In-Reply-To: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797207599; l=1249;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=BCzG8+sCLC5mE8d3+8jdTaTg2qDNYDpYdjw4EC7eOi8=;
 b=iFxvIAKcugXJdrL7DQoPgYwSxqSMEzE4vbhW7p2DoXaBLp85xSDKnJ5GIxHzqfqMpUgmW979W
 yXJ8n72zSatD98AR62hp0SN8sF9StljS4zubH+GklW5VRX3nexBe2B6
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mlx90632_write_raw() accepts emissivity values below 0.001, which are
stored as 0. The object temperature calculation then divides by a
value proportional to the emissivity, so the next object temperature
read triggers a divide by zero and an oops.

Reject emissivity values that would be stored as 0.

Found by a static analysis tool.

Fixes: c87742abfc80 ("iio: temperature: Adding support for MLX90632")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/iio/temperature/mlx90632.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/mlx90632.c b/drivers/iio/temperature/mlx90632.c
index 74ae36f74e8b..6e7cbc11a8dc 100644
--- a/drivers/iio/temperature/mlx90632.c
+++ b/drivers/iio/temperature/mlx90632.c
@@ -1058,9 +1058,9 @@ static int mlx90632_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBEMISSIVITY:
-		/* Confirm we are within 0 and 1.0 */
+		/* Confirm we are within 0.001 and 1.0 */
 		if (val < 0 || val2 < 0 || val > 1 ||
-		    (val == 1 && val2 != 0))
+		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
 			return -EINVAL;
 		data->emissivity = val * 1000 + val2 / 1000;
 		return 0;

-- 
2.56.1


