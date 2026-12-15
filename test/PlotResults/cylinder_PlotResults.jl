include("PlotResults.jl")

function fcResPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=8.1, h::Float64=7.5)

    #Residual vs iters

    SCvv1   =   NaN

    if StudyCase == "em20" #epsilon=1e-4, m=20

        SCvv1   =   [[7101,7104,7107,7110]]

    elseif StudyCase == "em100" #epsilon=1e-4, m=100

        SCvv1   =   [[7102,7105,7108,7111]]

    elseif StudyCase == "em400" #epsilon=1e-4, m=400

        SCvv1   =   [[7103,7106,7109,7112]]

    elseif StudyCase == "fm20" #epsilon=1e+2, m=20

        SCvv1   =   [[7201,7204,7207,7210]]

    elseif StudyCase == "fm100" #epsilon=1e+2, m=100

        SCvv1   =   [[7202,7205,7208,7211]]

    elseif StudyCase == "fm400" #epsilon=1e+2, m=400

        SCvv1   =   [[7203,7206,7209,7212]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

        fvv1 = Vector{Vector{Float64}}()

        for ii=1:length(SCvv1[1])
            aux = GetVbles(SCvv1[1][ii], ["fnorms"])
            push!(fvv1, aux[1])
        end

        vviter = Vector{Vector{Int}}()

        for ii=1:length(fvv1)
            push!(vviter, collect(0:length(fvv1[ii])-1))
        end
        

        PyPlotFigure(
            w       = w,
            h       = h,
            bottom  = 1.1,
            top     = 0.7,
            left    = 1.8,
            right   = 0.4
            )
        colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
        labels                      = ["II-L", "II-R", "I-L", "I-R"]
        for ii=1:length(SCvv1[1])
            semilogy(vviter[ii], fvv1[ii], color=colorv[ii], linewidth=1.2, linestyle="solid", marker="none",label=labels[ii])
        end
        legend()
        ax = gca()

        for label in ax.get_xticklabels(which="minor")
            if occursin("6", label.get_text())
                label.set_visible(false)
            end
        end
        ylabel(latexstring("\\Vert\\mathbf{f}^k\\Vert"))
        ylim(1e-14, 1e10)
        xlabel(latexstring("k"))
        tick_params(axis="both", which="both", labelsize=7.0)
        grid("on")
        if StudyCase == "em20" || StudyCase == "fm20" 

        title(latexstring("m = 20"))

        elseif StudyCase == "em100" || StudyCase == "fm100"

        title(latexstring("m = 100"))

        elseif StudyCase == "em400" || StudyCase == "fm400" 
            
        title(latexstring("m = \\infty"))

        end
        
        if SaveFig
            savefig("$(FigUbi)SC$(StudyCase)_f.png", dpi=800, pad_inches=0)
        end

end

function gcResPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=8.1, h::Float64=7.5)

    #Preconditioned residual vs iters

    SCvv1   =   NaN

    if StudyCase == "em20" #epsilon=1e-4, m=20

        SCvv1   =   [[7101,7104,7107,7110]]

    elseif StudyCase == "em100" #epsilon=1e-4, m=100

        SCvv1   =   [[7102,7105,7108,7111]]

    elseif StudyCase == "em400" #epsilon=1e-4, m=400

        SCvv1   =   [[7103,7106,7109,7112]]

    elseif StudyCase == "fm20" #epsilon=1e+2, m=20

        SCvv1   =   [[7201,7204,7207,7210]]

    elseif StudyCase == "fm100" #epsilon=1e+2, m=100

        SCvv1   =   [[7202,7205,7208,7211]]

    elseif StudyCase == "fm400" #epsilon=1e+2, m=400

        SCvv1   =   [[7203,7206,7209,7212]]

    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

        gvv1 = Vector{Vector{Float64}}()

        for ii=1:length(SCvv1[1])
            aux = GetVbles(SCvv1[1][ii], ["gnorms"])
            push!(gvv1, aux[1])
        end

        vviter = Vector{Vector{Int}}()

        for ii=1:length(gvv1)
            push!(vviter, collect(0:length(gvv1[ii])-1))
        end

        PyPlotFigure(
            w       = w,
            h       = h,
            bottom  = 1.1,
            top     = 0.7,
            left    = 1.8,
            right   = 0.4
            )
        colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
        labels                      = ["II-L", "II-R", "I-L", "I-R"]
        for ii=1:length(SCvv1[1])
            semilogy(vviter[ii], gvv1[ii], color=colorv[ii], linewidth=1.2, linestyle="solid", marker="none",label=labels[ii])
        end
        legend()
        ax = gca()

        for label in ax.get_xticklabels(which="minor")
            if occursin("6", label.get_text())
                label.set_visible(false)
            end
        end
        ylabel(latexstring("\\Vert\\mathbf{g}^k\\Vert"))
        ylim(1e-14, 1e10)
        xlabel(latexstring("k"))
        tick_params(axis="both", which="both", labelsize=7.0)
        grid("on")
        if StudyCase == "em20" || StudyCase == "fm20" 

        title(latexstring("m = 20"))

        elseif StudyCase == "em100" || StudyCase == "fm100"

        title(latexstring("m = 100"))

        elseif StudyCase == "em400" || StudyCase == "fm400" 
            
        title(latexstring("m = \\infty"))

        end
        if SaveFig
            savefig("$(FigUbi)SC$(StudyCase)_g.png", dpi=800, pad_inches=0)
        end

end

function errscPlot(StudyCase::String; SaveFig::Bool=false, w::Float64=8.1, h::Float64=7.5)

    #u-u_exact vs nIters

    SCvv1   =   NaN

    if StudyCase == "em20" #epsilon=1e-4, m=20

        SCvv1   =   [[7101,7104,7107,7110]]

    elseif StudyCase == "em100" #epsilon=1e-4, m=100

        SCvv1   =   [[7102,7105,7108,7111]]

    elseif StudyCase == "em400" #epsilon=1e-4, m=400

        SCvv1   =   [[7103,7106,7109,7112]]

    elseif StudyCase == "fm20" #epsilon=1e+2, m=20

        SCvv1   =   [[7201,7204,7207,7210]]

    elseif StudyCase == "fm100" #epsilon=1e+2, m=100

        SCvv1   =   [[7202,7205,7208,7211]]

    elseif StudyCase == "fm400" #epsilon=1e+2, m=400

        SCvv1   =   [[7203,7206,7209,7212]]
    else

        println("The case ", StudyCase, " does not exist.")

        return


    end

    errsvv1 = Vector{Vector{Float64}}()

    for ii=1:length(SCvv1[1])
        aux = GetVbles(SCvv1[1][ii], ["errs"])
        push!(errsvv1, aux[1])
    end

    vviter = Vector{Vector{Int}}()

    for ii=1:length(errsvv1)
        push!(vviter, collect(0:length(errsvv1[ii])-1))
    end

    PyPlotFigure(
        w       = w,
        h       = h,
        bottom  = 1.1,
        top     = 0.7,
        left    = 1.8,
        right   = 0.4
        )
    colorv                      = PyPlotColors("jet2", length(SCvv1[1]))
    labels                      = ["II-L", "II-R", "I-L", "I-R"]
    for ii=1:length(SCvv1[1])
        semilogy(vviter[ii], errsvv1[ii], color=colorv[ii], linewidth=1.2, linestyle="solid", marker="none", label=labels[ii])
    end
    legend()
    ax = gca()

    for label in ax.get_xticklabels(which="minor")
        if occursin("6", label.get_text())
            label.set_visible(false)
        end
    end
    ylabel(latexstring("\\Vert \\mathbf{x}-\\mathbf{x^{ex}} \\Vert"))
    ylim(1e-14, 1e10)
    xlabel(latexstring("k"))
    tick_params(axis="both", which="both", labelsize=7.0)
    grid("on")
    if StudyCase == "em20" || StudyCase == "fm20" 

        title(latexstring("m = 20"))

    elseif StudyCase == "em100" || StudyCase == "fm100"

        title(latexstring("m = 100"))

    elseif StudyCase == "em400" || StudyCase == "fm400" 
            
        title(latexstring("m = \\infty"))

    end
    if SaveFig
        savefig("$(FigUbi)SC$(StudyCase)_err.png", dpi=800, pad_inches=0)
    end

end
