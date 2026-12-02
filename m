Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229059;
	b=1nv5sc/ltxWM8KzESYqmJtzXErT7qw7bDWARie28di1d+5DcusCuhXzKId6RLWrmhT6Q
	 WOzUo8oGF2puqmC8Cd3WDK4VCFJ53wSdoUuZ9uzrzgSbflpwhIjCt20wV4iBS1/x9UmQT
	 v7ZX33sHaYJluWHpwC4m3Psb+Vuj5CNM6RCA4Rh14B1rCu5zYNy84SEBqtAMu02+Ax1e6
	 xB/XBGl6kRFfUEpSnRJmfvh6X2M7RV+w5eaIE9fIH7chL1PiVki5bgE0vzFostvCJQ1z/
	 wQFthnq7O9LYyAOX1ugv937AMtooI8ShvBQ8YhX4sQa2ZhCRtX408GA/s5Zdw4wkAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
	b=e7qITL5AZOy+RonU8XEaHlo7pK1X71aKGJFfUUx7n0e33T4HaA/qZLcpBEWQQgiNoM2r
	 ijcu90UCct0eBmn8NDpIXLkDGVkrHXFLHn0Z+uIeE8gRf+bMzu50CSFCTgkDA0M29RNfS
	 4QYxlVbapqTvpdFkucJ/lv+js/LgY9SC5ZWjC5gskFVFcXsnbP+/n9hLPhSPS1C7CXLzB
	 vaThKU61zYJ1EHRE3cG/H/vlU/7klv8pgJfsHHakC97wWfVTGBZYNxJPKQC+IQRG3PAck
	 0BLOtczhsoMRD/gne2137sfqS8DaLo8m4sjKHNyWmnuKozX2Scuqj9dIHcuxQwNk36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKnRo27c;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5065606A325
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 16:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5065606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKnRo27c
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d822a548so984473eec.0
        for <linux-pci@vger.kernel.org>; Wed, 02 Dec 2026 08:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229058; x=1796833858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
        b=UKnRo27chZUZO3OiQ22+j/oPEFDy6fGO5RwZb5gsOkEYbWw9X33TJh4SVfwGV5VYKm
         MH0UKnKObQCg76Gu2aouaPyDtFDG6KQm7ucRMJPpJICrH5Narw+gLD094j+JZFH6qPTJ
         J6rl0mpzLAWAvPCVbXOtya35913jwITegBYNIAb+qvE1dxgA/wkvZj8r0wOX5QCLEZIm
         +TQkuAlgZMq6wmTo5R6Z/b1I9XnaHNiSOgPNb7qaxcU+WSD+3LY35mBNsk3nzBnEFgYl
         HCrJTa0wyEDQ0y84QGEbQx812YMzdPsuPSc8enFr2kS+gpAmb91Snadzu/PWg3LQGqja
         mjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229058; x=1796833858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rz1EMbG7iEwcz5QT8lhKeUWz8CQm0G/G9i90aHFqmbc=;
        b=FXUdQkEVGrXQ4rV7cegfaT6BxaMlHTcRXGBfUJjPb7884e8Pk4Fkd/YytAmL+cuMIA
         7rF+3hNuVYXs2rHtszybsXB8cCrDqIdWlQbrBNdcXhdrLLTZZ7fgbllbMRPiWpQ6ODZN
         +RNK7Qaw+Gxh8Kma3ZDY9jclm+Wf4FlkRKpRHARRJ5BhzV3eI4pevO2iK/tHjsd9YdV0
         p8ON6BQUxbnEW2DOhxSO19nJTBOp4EVfbjpkva4Tai0UFaXmp35y1Q0gTykfznPv6c8Q
         0W7GLrU1SJkkLVn0lJfFKpHFjj50ldgSZ3qQlvZPA1zqHvJFoh29dlBtUcPR+rzYpLdw
         BJ2Q==
X-Forwarded-Encrypted: i=1; AL+hErFWp+ks/3Z/50nnQJbDhlqbORG1H6UBqG33KQQGoJWo2H+hVeevO5LXSaebl4FhcMt9wMv3hM+367M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LHqo+W8wkNuYdYWlEW72gzGSR3JOgcZpX1jcA2n7m3N6gCtAZ
	SHi1EDaQoRBTAk0DwwrJoazvKpQE0u5SIfkS7R8NC8L671njtGlN9eea
X-Gm-Gg: AZFdTZf88iUPCYCK9oBtRnan0aSeJ1Qt/8UESvlPhqc28Z2nAwKJfD8DLFc2T8pEyiT
	JwDTr+6XNEyi69vIMlGn57CsDB0sVhpKx58F79cwjYwyxeIMi2navSZZX0Qui1zBRhphSkoww02
	DOp2I/Nmv2sG6JYFnvMSI+UaUcUdRQa+6Sg5jbArpJlAvy+uLDiz2FJ1mNmaUMpFx1Q5PawSYz3
	ACo5jBgjr8xcO5mRPNsKvT3MrRPByrfkISWtctqSWhZL0LhzvW4ua/c9kBA3jioBtml/JEpp3Lp
	AlFqu8iH0tetoW9+sZUtJZU3drF1H2TR6AlO4t55pUip55AhedTQejjJUGZJFEVTmLiaFrjLku0
	WU+0T9RrUGOe14C/b7rlmlCxdurA6b4tTB8Cadapbbv+1yD4VdH43ib4Lxqe6ogMM/if6oilOqf
	xE9mk10jzWV2OVSZ95m7AQ/50IVa/ENt8X1H3G6h7dDMBnsWMjaiTBq/Dkvl2g1XMQrV1HPpHG2
	C06C1vICLIg3A573uJfb3VMG6MeuN+IXBLlSMYz0+ROz9eCXMUn4vjfEmQhTKcznzoVewp4B6YP
	DEHq18Ci2Rc06sXMP9Gj0DVT2zDOI6TPI2KSmHWs4dnNEH/8FGpXK2Ewvy07yj6ON1aNjOh+WRe
	pFDq29WKdgj793euzIPspRlO7PYTenDt8QB2SpMhyAa0SYoaT3vA+uCW6o05+Qol1Q+Y9gGgrBp
	sldaIzRSymb1HpnVvEIB/tU3HsCtrCrSPhbxGlHYstuDev2JYm8jMSeM/KMJtCZ7yQDudDHtTcU
	Q==
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr57441250c88.0.1796229057623;
        Wed, 02 Dec 2026 08:30:57 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm154641925c88.9.2026.12.02.08.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:30:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 22:00:47 +0530
Message-ID: <20261202163047.54901-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki <rafael@kernel.org> wrote:
> Which means something like the attached patch (please test).

Thanks. I will test it on the same machine, with the SD reader unbound
and its root port in D3hot, and report back. It will take a few weeks,
as it goes into my next kernel build.

> No, it's not this one.   This commit is from March of 2009, before the
> introduction of runtime PM.

Right, sorry about that.

Navon
