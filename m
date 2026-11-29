Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986487;
	b=ZvmsO4k118/Mwgt1GTivIvVCGPHsFcLOhzDe83wZQDrPfmrNuhOFb8Da3piUkCtzoOmf
	 13foF6/FZkW2UIrYtJP2rQM0NQDEjXh3vB6hfE5sF6TlnBmg5JCVFZPzF/idnT5FA0yaL
	 ripVO5JB/GdzWP8L19Gs0z5wL0Kmt8aG8Rs64WjjtIgMqsSAoigBfJ+wHGkBrYXL4QdjW
	 jEA1dglC4mllsUwbiGwqNQuKRRtxiByziAAZ31Ol6swToGqgfvQ7oeQmdxPwK87ry3BK6
	 mC/Lmc6ue0JBwvRAf6KFNGgxUx5amow1v6ZKa6pN/okebjbzCcs/XXOU3+p5BakNjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986487;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rVNmgP/njzWWXQC4CareqdV7d8hDZWI9LkgrU0IEfF0=;
	b=aU5D/5mDPUxo234ebk/9a3t7/+2B5hDDJnUeATpVE+G3HYCcmsm28fznU59NwLoXHqK8
	 31EXX3EgFP/ZhFy2IUR41cby5/WRz1iDqzWa4vOt5ya1A93Alw4Syc9XS6UOUJ/KTgFaD
	 vuKmlL0XVeXbcspBYpQo4w6jiJ3d5uacsV3zfBD6aEa8Y2rFPkCLwEjdfWkTNbHquH2wf
	 lz1TUAnMTEtQgSg0z4Fjr/sIuFemkatcjNf0MZOPSTL0gvkfzqi1medbU1gBHsRJN+vA0
	 Nq7S8PCo/nypWPHzAVh8b41+pPkZzEhuz2DBnnPcmE3sOFE2TAvrRg0uwCx3HQxcEUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjbpk9MA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CBD606A31C;
	Sun, 29 Nov 2026 21:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjbpk9MA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B5F1F0092F;
	Sun, 29 Nov 2026 21:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986487;
	bh=rVNmgP/njzWWXQC4CareqdV7d8hDZWI9LkgrU0IEfF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gjbpk9MAazZV5s0dQVJ4fx6+axhTfnbmHY7pOIWqHO3XWStGSwgspZBwelTImZoGE
	 kUDCdNXm9XMwkzrSr52O+zpGFsrO/2J4cYnH2u7LLDg/wFQ9KhmePvlpy4K9QBV9PE
	 3UHxe+9QUYYbSyEBb7Ms9dDy0sdPxDpk8RerfB76tK7KR+jBNB1YKaod8mjgezlt48
	 IKgn1Rqv8s8SVV+OE4ZiZAwHvpqnlVBVGHCVGPJzNj6Lp1z7xdU29HAG4UgqExKxVN
	 uMPd8CtcnPQkk4gQOABPPpdZc8QH/9qzOAhv8p/TOISLvpxW+9XLsFybPwbYq4lIDi
	 BzzIP2+oQvzhA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:34 +0000
Subject: [PATCH 23/25] iio: light: as73211: claim direct mode before taking
 the lock in write_raw()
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
Message-Id: <20261129-messing-fixes3323-v1-23-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=F6qKw2u+0KtdsfpMDc574RLAmSNJXqJuPjOTLnhaqSU=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPcn+Wqoc38piohiNY6VpOucTN34bI5bjy9k
 lZek0UHRF+JAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT3BEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiForEACbmIlibYLYSVt3oW4DIjJwgtc9z/Ogjf0BYtloQBb7YpQ
 T1IlgVYfuLLV9tfz47NjPZDrXulrlksNpECos1w2y9brIokeQ8Gz9FPBq6KR7dH69P8MHcU2wBQ
 hlFnKTK2jgXG3YuPYN+Qqj/Yr/Hfl2bYR/5ZctynqRf/67o7FDyQrUHjV+lp0xCcplyUEN3Ec+A
 LSxo8jfF41c9ZfKs0mTOz2Pw9XrFkAzBhHD3QFfdvAK5cqyuo3ZUKxG/65cGbHpYdSuXWZHhYym
 gpVQK1NteV0rqwMxsiFitNH0DizKkUUj1yduEZ/Nl3F9QLfxgomMOZcNHm4MDP8rqHaPAw+wcA5
 RIVvD6PZ80N3BeNbYC5cm4spSd8WX0xD7/lk3+UAOvOyomlIPBL00ifgOBT/jivWPB7TLSN9XCN
 kiul9hvDK4VW0wjoXp8MvJMA8LZObguQB3F8wjMbHkGMw7EJ8Pv3dzXkQdGa4sF5sSpipeuGZdu
 21Sey02BK3Ycrj0asR0OcdnL7hLCWSaPjdV4B1werA0AuhN7mtQx3keqyyTsmor83rnUsSY0uO/
 3Isjir06d93p+4GGct7Qx/qoOniEJOPtGyQ8EcUf3+9VoO2WB/YVVXxqu8Kk823J1CwkJMcDVgz
 qLh50/nbXe3O/olUebFCyA3CG/4VbycPf9gOn9g==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Resolves a fairly hard to hit deadlock.

write_raw() takes the driver's lock and then claims direct mode, which
can block on the IIO core's mode lock. The trigger handler takes the
same driver lock, and disabling the buffer holds the mode lock whilst
waiting for any running trigger handler to finish. A write racing with
disabling the buffer can therefore deadlock.

Claim direct mode, using IIO_DEV_ACQUIRE_DIRECT_MODE(), before taking
the lock.

Fixes: 403e5586b52e ("iio: light: as73211: New driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Found during preparation of a larger LLM assisted rework.
Expect wider driver improvements in that.
Build tested only.
---
 drivers/iio/light/as73211.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/light/as73211.c b/drivers/iio/light/as73211.c
index 675866029cd7..f947f3eee1dc 100644
--- a/drivers/iio/light/as73211.c
+++ b/drivers/iio/light/as73211.c
@@ -609,17 +609,14 @@ static int as73211_write_raw(struct iio_dev *indio_dev, struct iio_chan_spec con
 			      int val, int val2, long mask)
 {
 	struct as73211_data *data = iio_priv(indio_dev);
-	int ret;
+
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
 
 	guard(mutex)(&data->mutex);
 
-	if (!iio_device_claim_direct(indio_dev))
-		return -EBUSY;
-
-	ret = _as73211_write_raw(indio_dev, chan, val, val2, mask);
-	iio_device_release_direct(indio_dev);
-
-	return ret;
+	return _as73211_write_raw(indio_dev, chan, val, val2, mask);
 }
 
 static irqreturn_t as73211_ready_handler(int irq __always_unused, void *priv)

-- 
2.56.1

