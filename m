Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997645;
	b=T6/kW4HKykeUJZhLBWLw/AjLlNSVdgQ/970cpCa+ML8Cdt8ooAIMRoRDfy0US3gEmnOU
	 rK6eQvEo8xsJ/uSdw4ZrPP+1mIEG9JCXebYFwgEhCj+uzWoFbpHx4GFAoCeg1j9nbQWud
	 oRzRWijNimiu99P+KzNOeatyfi2VnxazOWZme0bz+RU8oaJ1PTGjqSNYe0U3KpT2AgVb1
	 wcpv2f02pfq3MMaqYCrGEfZ3No2Ka93ajnJf4+Zoko3JCH1LxUia6fDHFY5B9TJW9Rbl8
	 5zuEMTqdnedNE4O9hxstH7QIDqahWfS/tesd77sTkVXKpCayTfNzWLMIJboPfVXmClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997645;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=j0W9/3gqfqEaL02SaAP70clFMP5eXJEHzU5npyUlTKM=;
	b=3CSk7GTd5049eQmn/tv+QWYxUdiFZjIbskxvw14VC/6qQixAaI7v6p0wqp8AXk86Y5Zq
	 e0eeCglTSBxZm/HYvxAfZdtbZwooF4W9ng8dQX0M7dJOFZMkMouQDNmjr3cNKNrzs6m4A
	 CCNclxabpPvxQda4AbnNQ6ff2QqCUkBW97+GBIw9bkCmq1T9AEWF7ehJPpmuiKujeaJMO
	 Y/oK66FHGa4HUwr3vs5WrSleMv2TGGpTaYMbP5rcOY0icBwvoYxVAqmVKgwlUV2yLraTD
	 GNwZjkFeoRN4qIvFS81mJMTrPbNnc5G7I61Pg6PrLm3RWpzWQBUrWUcxgO2nJINBj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE1JERzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8866606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE1JERzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3374C1F0092A;
	Mon, 30 Nov 2026 00:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997645;
	bh=j0W9/3gqfqEaL02SaAP70clFMP5eXJEHzU5npyUlTKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hE1JERzzt6PhfPTp43iTyQSJyAEddRoEdiZwiiG3l7uwXCf02G1UEcc9ZC0Z7qni3
	 Tstblr/6twjxqPTysw7lrq+zqMBKtNtUmk4m1YzdjlTiij4obC70Jebya1hOtQw+VQ
	 yHkBikm3v7yjJFLwZbJYvPq0Z41P5hBfl3D/CO8qVSa9Of/6gOLylAX+9ZhHW4nBoo
	 vE7wHEwThN2Kj3AB1DCemxQgv8I6ylWn/eWEXhsj2lwqhSUuJSVD4GjQM/wzlOrXfp
	 pcwxLfcrXLAA3wXypTOiAYa+2pVvVqAciDbGY4nFE+5zD5Ire7FuOuaDKuMgLiO58l
	 2PkdDYZzZuvmQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:35 +0000
Subject: [PATCH 10/15] iio: adc: ad_sigma_delta: use an immutable default
 trigger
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
Message-Id: <20261130-messing-immutable3323-v1-10-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=oq6+beWR+rq80sJ5HWhpxkfP6GWQnuconbwB28mLhZ0=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wsRGKC9+mhxUuq8qkkoccLbYBW99EIWePI
 45eh+wJU4uJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiCi3D/sFTGC49aS9aqJ/tHR4zZPMWKOOzhesOHCeP+7+3N7g/Wd
 Nd1wg0R8Laj9tDcc36b7oQ5gYY+XvKygRyHvf6m6wXHbKk7d/sQof81a8iRLv5KioG2apL6pthN
 9LDDQ39GtvrEp3gAPz5lAKiHMSl7uJQ2l9pfFU8zh/GYuOkbv4MP63bylqvTPiGrFSOPJnjZw52
 CD7Mopq+dcHX30a5QPBy6FFRmlw06MdG4BRjpXMmny0SdZ/dwtDGfmckFDyhtpQCQWtxhokbgbL
 SrpkCh0hQHrHR/F2v3657wusIIUPoD6rxw6TKGle3e4FG/yYQudKM4dRxXP11TUEOOjK9YC7vIx
 BbGRzXhKe35dAh2UwMmf0xKr2lKNpJz8eMp1uXhw+dzFdflmC27xAjkYxlyY3TJY45t63YCHUGB
 V4+HlPS6JhZ6pBZAaTdKlrZQ2lm/TqpGhm1LAN4LU13Duyf8162btWMS6P1k4rfSLI+wvTS692a
 4Kplx7CUkOmdS6y5GiguH5MlrE6IsTVHxmso2SPxBtOFNDlvQ4o0vRfZ61bN1T1iIY21ALmMXOy
 zulxTwbiPq6ZoIW9Zj/vPc59bekv/vRcuGZkS2qWmL886GOy5aZocEUSSPlwAl6gPV3d4nR056Q
 yeq45XK9iTaK9A6SG1Sk3uD858C8nUr8WQNIIxQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in devm_ad_sd_probe_trigger(). The IIO core now takes the
reference during iio_device_register(), so it is not leaked if probe()
fails after the trigger is set up.

All users of devm_ad_sd_setup_buffer_and_trigger() register the device
with devm_iio_device_register() and none of them, nor the library
itself, access indio_dev->trig before that point. The data ready
interrupt handler polls sigma_delta->trig directly.

All users other than ad7780 restrict the trigger to the device's own via
ad_sd_validate_trigger(). The library relies on that trigger: the data
ready interrupt it requests polls sigma_delta->trig and the buffer
enable and disable paths manage that interrupt. Making the trigger
immutable has the IIO core enforce this for all users.
ad_sd_validate_trigger() is removed in a following patch.

This changes the behaviour of ad7780, which previously allowed any
trigger to be bound. Given the above, using any other trigger was
unlikely to work as expected.

Potential userspace ABI impact. Previously the trigger could be cleared
by writing an empty string, or any name that is not a registered trigger,
to current_trigger. That now fails with -EPERM, as does selecting a
different trigger, which previously failed with -EINVAL. Writing the
name of the current trigger still succeeds. It is possible some userspace
code relies on this tear down behaviour though note that code won't
work with existing immutable triggers.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/ad_sigma_delta.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad_sigma_delta.c b/drivers/iio/adc/ad_sigma_delta.c
index 8e96e88c9de6..6a5af8ffa281 100644
--- a/drivers/iio/adc/ad_sigma_delta.c
+++ b/drivers/iio/adc/ad_sigma_delta.c
@@ -796,8 +796,10 @@ static int devm_ad_sd_probe_trigger(struct device *dev, struct iio_dev *indio_de
 		if (ret)
 			return ret;
 
-		/* select default trigger */
-		indio_dev->trig = iio_trigger_get(sigma_delta->trig);
+		ret = iio_trigger_set_default_immutable(indio_dev,
+							sigma_delta->trig);
+		if (ret)
+			return ret;
 	}
 
 	return 0;

-- 
2.56.1

