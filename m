Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272939;
	b=NjNcHi29oVZGTMERvkhidarRnh7ImbxLgED90cvhE/jFSZeOEwB1mLk7+rIMRcnfCbF5
	 SLQybgO9xzt89pyRUtpLvVpAItrDLMlHHnuHzks9eSiAlcE5MU7uZULc+juSFTdvVqBZc
	 iTT0KZMN8riWtMVYf1HYwmAZ6GbO7uAQ4LFStpcNV1S7Er+j2BoFzMBmwwWlxoYA+GSjb
	 sSJFEPuy0RuHj56ClQcOGX9yNcAMYuTGQt7nYO9YEtqXthMMvxxqjun8+zBUFbTIpti28
	 FllaNfD/nshQnBQhEWXKuo5sakL0waItZI+7eIYXs9/KyzOkhS47qwsTtFARsles9SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
	b=NBBjsL5YEBDEJ3sdKmqvMMr9s1lPW2yK5xRuk3OY6Kp91QDiHfC0k33uVLchXRni2aTG
	 +8wMTZS0+C3fsjFf5XUG8Khs3m0gQcilIT604FgIsJXjaD8iQofCka/hbGA0sXDBa4X24
	 I7yQ9s07lb0eoNVH/UWPL5T4w4wl4z6fCY+OKWCGdZiRTwmKcrrbA2XlmqN93ZBqtVKNk
	 RScwvn8feWjc+fBBUvQit2hl40EZ7KAhhK7JvL721pK1Ln+PAWj0ptrB8Q+WlMNxpUdBP
	 +cU96TD7rEsPbrt4M0DotZXgWNMxSsv/savHawHHBFQ/3Uu+s1UIc9OAhAegiGiT+Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hE0xRDCH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED41606A31F
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hE0xRDCH
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55410acdb0so494993366b.1
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:28:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272938; cv=none;
        d=google.com; s=arc-20260327;
        b=aM9NAzkvTtF6en1ncWbcMyroQHA1ubyiERkOJVOT2+K5CPKVxWps10i+N2RmJNEk01
         29dWZ9mxyvbkwBg4woxz0O6kzm5q8t8Xj30aLEvp+jTeRKUIzTzuU6dbZz4KGYAMMJYX
         EOqQOWAcBNgKS4Tco8mt6WAHOtKSDHSq8sMBcJ5F45JaUvk76p+uhhIHQC9F5M0TAsv5
         5naAOOcKPyGjEUveXJLgTD58MhngBFOcbIssguPUxJ2AGVVlyorOj2c8mE2nzUQGI08C
         FFUWVzhAI9AeCc3c6rBXy66uKRBax846Vue5BJxoRb04t482hxpgKTOyKxcDgm7TC9/a
         52zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        fh=mWagHqLvgnG/CFy28pgCQY90v6FQir8PwhKuQmTH5lY=;
        b=Vp2GJiGF1n5gvksn6R4zi35tYsycqYvP61V1AN7DghQvR1nWSi7szdUZUZE/3Q2n9v
         Tf60DqLi0r28HCCKo7NxO/y0Rg9MMOuU9aVyEDJYg0+2Au8sIlIW6xozmoCeJFZW1rnJ
         /ODTpFCEul0LHrleCRIUfZwIq06aaooybXEVjNZsdm4oqxkXvMx7jYTLmdWLzwzHBs5g
         qj7nQcXdMSHUHTobSFRMi+92jT+9nor2PExM5sOmxL6RPlui90H9ly4sWi0WRBlXQuIz
         BSK9zCWB5A/ZePKddVeGHzGRgufGtbITwNVGI28p2dy+5CPHocQEuiRPq6KPfoGzs0Li
         Bnqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272938; x=1797877738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=hE0xRDCHSm8IPKGByXwT2vXgx5X0eE0Ch4PdklN3ZEvJCjEmzsINOEib3W3a03eAu5
         hN5hxqmqc2iVH3dDKTe6rdM7s4yEJ98cODvSR226m76wcNwaDKLs67lbEmnYou81Dou2
         6FrPqEKTCr2VYPSl1ExvVTNrcVzzcKJQNF1kldmnfWkIbcHGTPb38JQht3HStlLeV/nt
         rjjT8oqA3tNj1+bCOSttDVJJIua3JjViOvqA+HFSPN5S69RTi2u+VJD9fQo9rElRO8+t
         AnI6iCzqHE3hweJBefxtDcPsX9+UPM57Ski/XOVf/qWfnbc860KBOJk5VXEDizhucnn9
         Cs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272938; x=1797877738;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=Wf8/XSoQ4PYaNSTiTwi2rux1tzlz1CiIQKiJ5UPyQFc7MS1yWpFlNHplQp0effw2K5
         LtqkNT4sTKjCbOHet+k+qi+ZlMFJICDZtfnLogCDwbx7WthTYwiWorE8l66ZA7Ok0fck
         KIug0FCa4GxnXJAz5Mf3SmCvudLtI1/Nm5UNKglfAO3jqzIiQLTQf4T4XWpk/6U5s0S6
         WB8T3lpvnlRsEgBw0+18LVcWLd/xijcv2/lOV1j1kzECpKL0EtB7+wzNKfLgvFLpXB16
         p8UpzQ5jmK9qhJC7VZ2jCoxLKIJS58Mbe99sNCKchKHB8YwdiVffiOyZec1CKftwDakE
         10pQ==
X-Forwarded-Encrypted: i=1; AL+hErFHEnicY0TfujXggrqvlhLgSL0VF4pV9Ygq8tt3Gt5J9E6qmU/hUWagW7KhDZZR7iufPu16qn1HbaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr/UhpGbV3NVd3MjX2yMkvQvJIjAv1vt9G2gguujfYdBvLuilb
	jm8QaJubF8Y4w3PH+P7LfXPCDh4zJsRenUjRV7uQxPuc26Uu2DQtOPdwoZkyPGV/2Ft7FzSA/ly
	cpsG2ZMPeQzcvrGr0npliiiLiU3ImrBj4nVBDtXjV
X-Gm-Gg: AZFdTZdymfOcI+84dsViJhQX5H0/uxCsxXu26YlvNoUnBIBw/34zuiNU/COJjXdh1Cr
	4hcnQwnlLkqVtc7t+8gftUQq2/PQKjKNj8tA+G82Fg/bs8m6d2ulbO04GR0zvXCc1X2mj5zE69P
	B/dx3IDmSOB8x+kO127BEChkJ1MUjr9gpdej7DqxSWOoof3VrI+qSnIrd1jMNlJJpyk34C+YLP5
	hUv0dMZs6ERPjJXemopNLCiz83q10x5aMYWc2DWcJ3VKPl5ZdgJ9NMJi4uqMLZDjUues4nDXaOd
	SCVXo1/hz/TJdaHDpSAHq7NfbzMNsFozFs4lGBBca/4wmsC/eXqljWe3DYlyYBVrZaVwFHdYpd8
	wnGaezTWAv8cNe1gaxtP+Pc2DFH5jXOKMXpY5Ke33jqbv5oq4NmMCteu7eWfOJghfgEm8SbNSQ1
	5x2Os3
X-Received: by 2002:a17:907:3f88:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c55f3a7bc76mr475532666b.10.1797272937197; Mon, 14 Dec 2026
 10:28:57 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com> <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org> <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
In-Reply-To: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Mon, 14 Dec 2026 10:28:30 -0800
X-Gm-Features: Aa3M54q45W1dsi0-iASfzYqN6WFKiK1NoYHmL3F3E5fXVJKUMoIozjxARgrSlcs
Message-ID: <CALzav=cYKs3_zBTMnWJrsFLhP_uXJGhYbTL7wuj_Ls=mTZtudA@mail.gmail.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>, kexec <kexec-bounces@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:33=E2=80=AFAM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> On Fri Dec 11, 2026 at 11:09 AM EST, Christoph Hellwig wrote:
> > On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
> >> >> it, since that's how drivers like vfio-pci are expected to preserve
> >> >
> >> > The main concert is adding it without a real user, which is a comple=
te
> >> > no-go.  But even with a user like vfio-pci (which should have been p=
art
> >> > of the series) this looks dangerous enough to not be exported global=
ly.
> >>
> >> Why do you say it is dangerous? What's so bad with modules being able =
to
> >> register with live update?
> >
> > That you can now persist arbitrary state for every piece of loadable
> > code.  This includes every bit of malware.
>
> As David said, dropping this export from this selftest series and
> landing it together with users vfio-pci or iommufd makes sense to me.

Based on your reply on patch 7 and our discussion at the Live Update
bi-weekly meeting, I will keep this patch in v2.

In v2 I have added a note to the patch under the --- that explains
this patch is also needed by iommufd and vfio-pci with links to their
series so that reviewers have the full context.
