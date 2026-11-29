Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986438;
	b=4SgQTXtP91IG2g8CLSz0o+Vv62agYtvpYbEEFcLid41xjQMVRvtLhTxTuD1r76vWGyYc
	 aEAu+zfOGFLYAg7xBjnhemlE2BWEJymikgTO029k9cPfC05GzukQsEsVJNjTvXbTsJ3+w
	 HRcV8jc+jkJnhNeSEkeBcFNK3VbMjD+//Don70QL2ATGJsB4vzMaVrhS7YOm4MeQlHxkM
	 mQykzi+jQRc9EGGAZY/Ckluko0zS2M/b65CrIRpQ91+z15nUp1TLlSS/DcVLpFQ62IDyn
	 rlt+fNCyUGavrkAl1Ut3wmhKnUTIQSW+pjmunzy6F3quPnj10gHwtlMJxRUaA1oPSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986438;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NGkcI2Ij5rogwIjVJLs3fInMpZM4lvwxlGzPvCHQY2s=;
	b=FvZMkE1DhZjJE1rMLwvWhFfSrjVpVbromRoKU48tRoDMTPKXOwukAhy0IYAwcDBjzhxa
	 oJJAyv83T86lAy4CIv0vRCNJ4Ab/XVOI7oHdHS1y8CLnaPv+tRNBll7BieSZKK4bYVBIy
	 Np2NuAeCNRRm9VkefXnlYk9HmfZjJ+D46rpzcJAlmXSPj2gB3+hn3aznvLCw8LzeUtDhz
	 kpg7qsemBUYyF+rI3T69ZJrywLiNPvK2Q1roJmdsUZKqZlUENonH2WVute1KtX60YYSe+
	 kroDFlV1NwHLD+xQDmmP+cVa9tMtPHPFRcaumTo6yVq6ywnEOU+aDuVAFitmh+cfo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbwe395F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CDA606A31C;
	Sun, 29 Nov 2026 21:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbwe395F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EF41F0092A;
	Sun, 29 Nov 2026 21:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986437;
	bh=NGkcI2Ij5rogwIjVJLs3fInMpZM4lvwxlGzPvCHQY2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Gbwe395Finbfy+tCMVJY3PO9VEKnsAliZiRyq2dAsAG8GnllOXNbvHlz66ttd4xHH
	 2tw1OeL/GecfwQ24O6HmHgfAU0dLcfjhGpNu0weT6R44URZ8U4W2zuiNp8jWGhXLTM
	 oTqFGorZ/9QMrz3TnX+CliClHXyNWfuUgz3+WEqKilmNfCPG1gBNSaM94rmecMx58y
	 7sKALeN9VLPk0kBYcm//XvCtVotQXMTqjOk9CgIPqmjrbPp+j9v9qX05YWz9S1+3JE
	 Xkzvp784qFOqdcVQfSbtttl8+vDb/NiZyP4css3XWTYQFT2F+0zBXpaE5rua3rXBO0
	 gY9Kj//+arbug==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:18 +0000
Subject: [PATCH 07/25] iio: adc: ti-ads8688: don't push an error code as a
 sample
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
Message-Id: <20261129-messing-fixes3323-v1-7-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1428;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=IBxXwR4v4tL+1NSGfnqYPoWRbQbNgNUkBK+M5zhisdA=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPapDMrM4SyN1AJVJNMImn1utIudyBoLUZ7k
 NnKycOqDp2JAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiBjbEACdA1044IMdPpcuAjnihYZMYS9Y8NHBF/D+AUay6O05inN
 MEwkOHorg+gJs+Ia/C7VwhAfXEsU81k3d8ZD/0l5hydv2K5HV5sWejICDfrokjNAXrNZLDabcDS
 jby6cKcwZGEho+vN44x8NokkO07c/3MXUE8VZbMzt5mrcq37kgFvwtlBYaZnslWPUT+X/ZNw8o6
 ZElkGChXqS7wSpB1CtThncHhMi5JKly9psl2gQ9Nk9Xhw/qQ8mWqhlsShl0HkFi2MYlV33otS7R
 9qk26mvYXmvyMNfaTadrPwKAGiTRTuRapHb3b5FF3TFBcXR8v7qbx7ZkvoB0MM/wBqFYwRL8u6u
 ZKLF7WgSeQIMVezsDSmaJxZ01NRV1JylSWxzkjT19LHianTwX3VoCjoyDZIBbGKBP0wlFhdBvnw
 QSb3q/IujNqAJ5PWYQB6tAjw7NPGzWflg0EvQ24HdcB3nMHfXPatDuieQcjpYUxwOdA3Oykcef7
 Quyh7GteNyj9ipm763HxfqSyzheY/jczwJdXMVOcThQGyG9S0tOeEuA1kdaHHBbA7QhgUF9yle1
 vpbNG/8L5Sn8L7eTNUiv7CupmEI1Rlgp6RGx+ZmDHTKi3aRg3mVAtq9DNv0R3q3plcSIJLME/RE
 TGKnM0zEKNBuMlIDRxzmd+pO0AqtpRzx9lmt+Pw==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

If the SPI transfer in ads8688_read() fails, the trigger handler stores
the negative error code in the buffer as if it were a sample and pushes
it to userspace. Skip pushing the scan if any of the reads fail.

Fixes: 2a86487786b5 ("iio: adc: ti-ads8688: add trigger and buffer support")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---

LLM assisted and found during a rework that will change this code a lot
so minimal fix for now.
---
 drivers/iio/adc/ti-ads8688.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads8688.c b/drivers/iio/adc/ti-ads8688.c
index 8ad070b5ec4c..5702b814b940 100644
--- a/drivers/iio/adc/ti-ads8688.c
+++ b/drivers/iio/adc/ti-ads8688.c
@@ -379,15 +379,21 @@ static irqreturn_t ads8688_trigger_handler(int irq, void *p)
 	/* Ensure naturally aligned timestamp */
 	u16 buffer[ADS8688_MAX_CHANNELS + sizeof(s64)/sizeof(u16)] __aligned(8) = { };
 	int i, j = 0;
+	int ret;
 
 	iio_for_each_active_channel(indio_dev, i) {
-		buffer[j] = ads8688_read(indio_dev, i);
+		ret = ads8688_read(indio_dev, i);
+		if (ret < 0)
+			goto out;
+
+		buffer[j] = ret;
 		j++;
 	}
 
 	iio_push_to_buffers_with_ts(indio_dev, buffer, sizeof(buffer),
 				    iio_get_time_ns(indio_dev));
 
+out:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

-- 
2.56.1

